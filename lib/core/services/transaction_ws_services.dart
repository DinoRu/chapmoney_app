// lib/core/services/transaction_ws_service.dart

import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

/// Événement reçu du WebSocket
class TransactionStatusEvent {
  final String transactionId;
  final String oldStatus;
  final String newStatus;
  final String reference;
  final String updatedAt;

  const TransactionStatusEvent({
    required this.transactionId,
    required this.oldStatus,
    required this.newStatus,
    required this.reference,
    required this.updatedAt,
  });

  factory TransactionStatusEvent.fromJson(Map<String, dynamic> json) {
    return TransactionStatusEvent(
      transactionId: json['transaction_id'] as String,
      oldStatus: json['old_status'] as String,
      newStatus: json['new_status'] as String,
      reference: json['reference'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  @override
  String toString() =>
      'TransactionStatusEvent($reference: $oldStatus → $newStatus)';
}

/// Service WebSocket pour recevoir les mises à jour en temps réel.
///
/// Features:
/// - Connexion automatique avec JWT
/// - Auto-reconnexion avec backoff exponentiel
/// - Heartbeat ping/pong pour garder la connexion vivante
/// - Stream typé pour écouter les événements
///
/// Usage:
/// ```dart
/// final ws = TransactionWsService(baseUrl: 'ws://...', tokenProvider: () => token);
/// ws.connect();
/// ws.onStatusChanged.listen((event) => print(event));
/// ```
class TransactionWsService {
  final String baseUrl; // ex: "ws://10.0.2.2:8000" ou "wss://api.chapmoney.com"
  final Future<String?> Function() tokenProvider;

  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;

  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 10;
  bool _isDisposed = false;
  bool _isConnected = false;

  // ✅ Stream broadcast pour que plusieurs listeners puissent écouter
  final _statusController =
      StreamController<TransactionStatusEvent>.broadcast();

  /// Stream des changements de statut
  Stream<TransactionStatusEvent> get onStatusChanged =>
      _statusController.stream;

  /// Est-ce que le WebSocket est connecté ?
  bool get isConnected => _isConnected;

  TransactionWsService({required this.baseUrl, required this.tokenProvider});

  // ============================================
  // CONNECT
  // ============================================

  Future<void> connect() async {
    if (_isDisposed) return;

    final token = await tokenProvider();
    if (token == null) {
      debugPrint('⚠️ WS: No token available, skipping connection');
      return;
    }

    // Construire l'URL avec le token
    final wsUrl = '$baseUrl/ws/transactions?token=$token';

    try {
      debugPrint('🔌 WS: Connecting to $baseUrl/ws/transactions...');

      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      // Attendre que la connexion soit établie
      await _channel!.ready;

      _isConnected = true;
      _reconnectAttempts = 0;

      debugPrint('✅ WS: Connected!');

      // Écouter les messages
      _subscription = _channel!.stream.listen(
        _onMessage,
        onError: _onError,
        onDone: _onDone,
      );

      // Démarrer le heartbeat
      _startHeartbeat();
    } catch (e) {
      debugPrint('❌ WS: Connection failed: $e');
      _isConnected = false;
      _scheduleReconnect();
    }
  }

  // ============================================
  // MESSAGE HANDLING
  // ============================================

  void _onMessage(dynamic message) {
    try {
      if (message is String) {
        // Ignorer les pong
        if (message == 'pong') return;

        final json = jsonDecode(message) as Map<String, dynamic>;
        final event = json['event'] as String?;

        debugPrint('📩 WS: Received event=$event');

        if (event == 'transaction_status_updated') {
          final data = json['data'] as Map<String, dynamic>;
          final statusEvent = TransactionStatusEvent.fromJson(data);

          debugPrint('📩 WS: $statusEvent');

          _statusController.add(statusEvent);
        }
      }
    } catch (e) {
      debugPrint('⚠️ WS: Failed to parse message: $e');
    }
  }

  void _onError(dynamic error) {
    debugPrint('❌ WS: Error: $error');
    _isConnected = false;
    _scheduleReconnect();
  }

  void _onDone() {
    debugPrint('🔌 WS: Connection closed');
    _isConnected = false;
    _scheduleReconnect();
  }

  // ============================================
  // HEARTBEAT
  // ============================================

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (_isConnected && _channel != null) {
        try {
          _channel!.sink.add('ping');
        } catch (e) {
          debugPrint('⚠️ WS: Heartbeat failed: $e');
          _isConnected = false;
          _scheduleReconnect();
        }
      }
    });
  }

  // ============================================
  // AUTO-RECONNECT (backoff exponentiel)
  // ============================================

  void _scheduleReconnect() {
    if (_isDisposed) return;

    _reconnectTimer?.cancel();
    _heartbeatTimer?.cancel();

    if (_reconnectAttempts >= _maxReconnectAttempts) {
      debugPrint(
        '❌ WS: Max reconnect attempts reached ($_maxReconnectAttempts)',
      );
      return;
    }

    // Backoff: 1s, 2s, 4s, 8s, 16s, 30s max
    final delay = Duration(seconds: _clamp(1 << _reconnectAttempts, 1, 30));

    _reconnectAttempts++;

    debugPrint(
      '🔄 WS: Reconnecting in ${delay.inSeconds}s '
      '(attempt $_reconnectAttempts/$_maxReconnectAttempts)',
    );

    _reconnectTimer = Timer(delay, () {
      connect();
    });
  }

  int _clamp(int value, int min, int max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  // ============================================
  // DISCONNECT
  // ============================================

  void disconnect() {
    debugPrint('🔌 WS: Disconnecting...');
    _heartbeatTimer?.cancel();
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _channel?.sink.close();
    _isConnected = false;
  }

  void dispose() {
    _isDisposed = true;
    disconnect();
    _statusController.close();
    debugPrint('🗑️ WS: Disposed');
  }
}
