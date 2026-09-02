import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/services/transaction_ws_services.dart';
import '../../../data/models/models.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/services/transfer_pref_services.dart';
import '../../../service_locator.dart';
import 'auth_event.dart';
import 'auth_state.dart';

/// BLoC pour la gestion de l'authentification
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  final TransferPreferencesService _preferences;

  AuthBloc({
    required AuthRepository authRepository,
    required TransferPreferencesService preferences,
  }) : _authRepository = authRepository,
       _preferences = preferences,
       super(const AuthState.initial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthSignUpRequested>(_onAuthSignUpRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthUserRefreshRequested>(_onAuthUserRefreshRequested);
    on<AuthTokenRefreshRequested>(_onAuthTokenRefreshRequested);
  }

  /// Vérifier si l'utilisateur est déjà connecté
  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthState.loading());

      final isLoggedIn = _authRepository.isLoggedIn();

      if (isLoggedIn) {
        final user = _authRepository.getSavedUser();
        if (user != null) {
          emit(AuthState.authenticated(user));

          // ✅ Reconnecter le WebSocket au redémarrage
          _connectWebSocket();
        } else {
          try {
            final user = await _authRepository.getUserInfo();
            emit(AuthState.authenticated(user));

            // ✅ Reconnecter le WebSocket
            _connectWebSocket();
          } catch (e) {
            await _authRepository.logout();
            emit(const AuthState.unauthenticated());
          }
        }
      } else {
        emit(const AuthState.unauthenticated());
      }
    } catch (e) {
      debugPrint('Auth check error: $e');
      emit(const AuthState.unauthenticated());
    }
  }

  /// Connexion
  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthState.loading());

      final userWithToken = await _authRepository.login(event.userLogin);
      emit(AuthState.authenticated(userWithToken.user));

      // ✅ Connecter le WebSocket après login
      _connectWebSocket();
    } on ApiError catch (e) {
      debugPrint('Login error: $e');
      emit(AuthState.error(e.message));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(const AuthState.unauthenticated());
    } catch (e) {
      debugPrint('Unexpected login error: $e');
      emit(const AuthState.error('Une erreur est survenue'));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(const AuthState.unauthenticated());
    }
  }

  /// Inscription
  Future<void> _onAuthSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthState.loading());

      final user = await _authRepository.signUp(event.userCreate);
      emit(AuthState.signUpSuccess(user));

      // Auto-login après inscription
      await Future.delayed(const Duration(milliseconds: 500));
      add(
        AuthLoginRequested(
          userLogin: UserLogin(
            credential: event.userCreate.phone,
            password: event.userCreate.password,
          ),
        ),
      );
    } on ApiError catch (e) {
      debugPrint('Sign up error: $e');
      emit(AuthState.error(e.message));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(const AuthState.unauthenticated());
    } catch (e) {
      debugPrint('Unexpected sign up error: $e');
      emit(const AuthState.error('Une erreur est survenue'));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(const AuthState.unauthenticated());
    }
  }

  /// Déconnexion
  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthState.loading());

      // ✅ Déconnecter le WebSocket AVANT le logout
      _disconnectWebSocket();

      await _authRepository.logout();
      await _preferences
          .clear(); // Optionnel: effacer les préférences de transfert
      emit(const AuthState.unauthenticated());
    } catch (e) {
      debugPrint('Logout error: $e');
      emit(const AuthState.unauthenticated());
    }
  }

  /// Rafraîchir les infos utilisateur
  Future<void> _onAuthUserRefreshRequested(
    AuthUserRefreshRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final user = await _authRepository.getUserInfo();
      emit(AuthState.authenticated(user));
    } on ApiError catch (e) {
      debugPrint('Refresh user error: $e');
      emit(AuthState.error(e.message));
    }
  }

  /// Rafraîchir le token
  Future<void> _onAuthTokenRefreshRequested(
    AuthTokenRefreshRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _authRepository.refreshAccessToken();
    } catch (e) {
      debugPrint('Refresh token error: $e');
      add(const AuthLogoutRequested());
    }
  }

  // ============================================
  // ✅ WEBSOCKET HELPERS
  // ============================================

  void _connectWebSocket() {
    try {
      debugPrint('🔌 AuthBloc: connecting WebSocket...');
      getIt<TransactionWsService>().connect();
    } catch (e) {
      debugPrint('⚠️ AuthBloc: WS connect failed: $e');
    }
  }

  void _disconnectWebSocket() {
    try {
      debugPrint('🔌 AuthBloc: disconnecting WebSocket...');
      getIt<TransactionWsService>().disconnect();
    } catch (e) {
      debugPrint('⚠️ AuthBloc: WS disconnect failed: $e');
    }
  }

  @override
  Future<void> close() {
    debugPrint('AuthBloc closed');
    return super.close();
  }
}
