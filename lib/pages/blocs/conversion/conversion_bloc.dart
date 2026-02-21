import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../data/models/finance_models.dart';
import '../../../data/repositories/currency_repository.dart';
import '../../../data/repositories/exchange_rate_repository.dart';

part 'conversion_event.dart';
part 'conversion_state.dart';
part 'conversion_bloc.freezed.dart';

/// Mode de conversion
enum ConversionMode {
  send, // L'utilisateur tape le montant à envoyer
  receive, // L'utilisateur tape le montant à recevoir
}

/// BLoC pour gérer les conversions de devises avec debounce
class ConversionBloc extends Bloc<ConversionEvent, ConversionState> {
  final CurrencyRepository _currencyRepository;
  final ExchangeRateRepository _exchangeRateRepository;

  Timer? _debounceTimer;
  static const _debounceDuration = Duration(milliseconds: 800);

  ConversionBloc({
    required CurrencyRepository currencyRepository,
    required ExchangeRateRepository exchangeRateRepository,
  }) : _currencyRepository = currencyRepository,
       _exchangeRateRepository = exchangeRateRepository,
       super(const ConversionState.initial()) {
    on<ConversionLoadCurrencies>(_onLoadCurrencies);
    on<ConversionConvertAuto>(_onConvertAuto);
    on<ConversionUpdateFromCurrency>(_onUpdateFromCurrency);
    on<ConversionUpdateToCurrency>(_onUpdateToCurrency);
    on<ConversionUpdateSendAmount>(_onUpdateSendAmount);
    on<ConversionUpdateReceiveAmount>(_onUpdateReceiveAmount);
    on<ConversionReset>(_onReset);
    on<ConversionLoadExchangeRate>(_onLoadExchangeRate);
  }

  /// Charger la liste des devises
  Future<void> _onLoadCurrencies(
    ConversionLoadCurrencies event,
    Emitter<ConversionState> emit,
  ) async {
    try {
      emit(const ConversionState.loading());

      final currencies = await _currencyRepository.getCurrencies();

      if (currencies.isEmpty) {
        emit(const ConversionState.error('Aucune devise disponible'));
        return;
      }

      // Définir des devises par défaut
      final fromCurrency = currencies.firstWhere(
        (c) => c.code == 'USD',
        orElse: () => currencies.first,
      );

      final toCurrency = currencies.firstWhere(
        (c) => c.code == 'EUR',
        orElse: () => currencies.length > 1 ? currencies[1] : currencies.first,
      );

      emit(
        ConversionState.loaded(
          currencies: currencies,
          fromCurrency: fromCurrency,
          toCurrency: toCurrency,
          sendAmount: 0,
          receiveAmount: 0,
          mode: ConversionMode.send,
        ),
      );

      // Charger le taux initial
      add(const ConversionLoadExchangeRate());
    } on ApiException catch (e) {
      debugPrint('Load currencies error: $e');
      emit(ConversionState.error(e.message));
    } catch (e) {
      debugPrint('Unexpected load currencies error: $e');
      emit(const ConversionState.error('Impossible de charger les devises'));
    }
  }

  /// Conversion automatique avec debounce - VERSION CORRIGÉE
  Future<void> _onConvertAuto(
    ConversionConvertAuto event,
    Emitter<ConversionState> emit,
  ) async {
    // ✅ CORRECTION: Accepter aussi ConversionConverted
    if (!state.isReady) {
      debugPrint('⚠️ State not ready for conversion');
      return;
    }

    // Annuler le timer précédent
    _debounceTimer?.cancel();

    // Récupérer les données via les extensions
    final currencies = state.currencies;
    final fromCurrency = state.fromCurrency;
    final toCurrency = state.toCurrency;
    final sendAmount = state.sendAmount;
    final receiveAmount = state.receiveAmount;
    final currentRate = state.currentRate;

    if (currencies == null || fromCurrency == null || toCurrency == null) {
      debugPrint('⚠️ Missing currency data');
      return;
    }

    // Vérifier le montant
    final amount = event.mode == ConversionMode.send
        ? sendAmount
        : receiveAmount;

    if (amount == null || amount <= 0) {
      debugPrint('⚠️ Invalid amount: $amount');
      return;
    }

    // ✅ Utiliser un Completer pour attendre le Timer
    final completer = Completer<void>();

    _debounceTimer = Timer(_debounceDuration, () {
      completer.complete();
    });

    // Attendre que le timer se termine
    await completer.future;

    // ✅ Vérifier si l'émetteur est encore valide
    if (emit.isDone) {
      debugPrint('⚠️ Emit is done, skipping conversion');
      return;
    }

    // Vérifier que l'état est toujours prêt
    if (!state.isReady) {
      debugPrint('⚠️ State changed, skipping conversion');
      return;
    }

    try {
      // Effectuer la conversion
      ConversionResponse result;

      if (event.mode == ConversionMode.send) {
        result = await _exchangeRateRepository.convertSendAmount(
          fromCurrency: fromCurrency.code,
          toCurrency: toCurrency.code,
          sendAmount: sendAmount!,
        );
      } else {
        result = await _exchangeRateRepository.convertReceiveAmount(
          fromCurrency: fromCurrency.code,
          toCurrency: toCurrency.code,
          receiveAmount: receiveAmount!,
        );
      }

      // ✅ Vérifier à nouveau avant d'émettre
      if (emit.isDone) {
        debugPrint('⚠️ Emit is done after API call, skipping emit');
        return;
      }

      // Vérifier que l'état est toujours prêt
      if (!state.isReady) {
        debugPrint('⚠️ State changed after API call, skipping emit');
        return;
      }

      // Émettre le résultat
      emit(
        ConversionState.converted(
          currencies: currencies,
          fromCurrency: fromCurrency,
          toCurrency: toCurrency,
          sendAmount: result.sendAmount,
          receiveAmount: result.receiveAmount,
          conversionResult: result,
          currentRate: result.exchangeRate,
          mode: event.mode,
        ),
      );

      debugPrint(
        '✅ Conversion successful: ${result.sendAmount} → ${result.receiveAmount}',
      );
    } on ApiException catch (e) {
      debugPrint('❌ Convert auto error: $e');

      // ✅ Vérifier avant d'émettre l'erreur
      if (emit.isDone) {
        return;
      }

      if (state.isReady) {
        emit(
          ConversionState.loaded(
            currencies: currencies,
            fromCurrency: fromCurrency,
            toCurrency: toCurrency,
            sendAmount: sendAmount ?? 0,
            receiveAmount: receiveAmount ?? 0,
            mode: event.mode,
            currentRate: currentRate,
            errorMessage: e.message,
          ),
        );
      }
    } catch (e) {
      debugPrint('❌ Unexpected convert auto error: $e');
    }
  }

  /// Mettre à jour la devise source
  Future<void> _onUpdateFromCurrency(
    ConversionUpdateFromCurrency event,
    Emitter<ConversionState> emit,
  ) async {
    // ✅ CORRECTION: Accepter aussi ConversionConverted
    if (!state.isReady) {
      return;
    }

    final currencies = state.currencies!;
    final toCurrency = state.toCurrency!;
    final sendAmount = state.sendAmount ?? 0;
    final receiveAmount = state.receiveAmount ?? 0;
    final mode = state.mode ?? ConversionMode.send;

    emit(
      ConversionState.loaded(
        currencies: currencies,
        fromCurrency: event.currency,
        toCurrency: toCurrency,
        sendAmount: sendAmount,
        receiveAmount: receiveAmount,
        mode: mode,
        conversionResult: null,
      ),
    );

    // Charger le nouveau taux
    add(const ConversionLoadExchangeRate());

    // Reconvertir si montant présent
    if (sendAmount > 0 || receiveAmount > 0) {
      add(ConversionConvertAuto(mode: mode));
    }
  }

  /// Mettre à jour la devise cible
  Future<void> _onUpdateToCurrency(
    ConversionUpdateToCurrency event,
    Emitter<ConversionState> emit,
  ) async {
    // ✅ CORRECTION: Accepter aussi ConversionConverted
    if (!state.isReady) {
      return;
    }

    final currencies = state.currencies!;
    final fromCurrency = state.fromCurrency!;
    final sendAmount = state.sendAmount ?? 0;
    final receiveAmount = state.receiveAmount ?? 0;
    final mode = state.mode ?? ConversionMode.send;

    emit(
      ConversionState.loaded(
        currencies: currencies,
        fromCurrency: fromCurrency,
        toCurrency: event.currency,
        sendAmount: sendAmount,
        receiveAmount: receiveAmount,
        mode: mode,
        conversionResult: null,
      ),
    );

    // Charger le nouveau taux
    add(const ConversionLoadExchangeRate());

    // Reconvertir si montant présent
    if (sendAmount > 0 || receiveAmount > 0) {
      add(ConversionConvertAuto(mode: mode));
    }
  }

  /// Mettre à jour le montant à envoyer
  Future<void> _onUpdateSendAmount(
    ConversionUpdateSendAmount event,
    Emitter<ConversionState> emit,
  ) async {
    // ✅ CORRECTION: Accepter aussi ConversionConverted
    if (!state.isReady) {
      return;
    }

    final currencies = state.currencies!;
    final fromCurrency = state.fromCurrency!;
    final toCurrency = state.toCurrency!;
    final currentRate = state.currentRate;

    emit(
      ConversionState.loaded(
        currencies: currencies,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        sendAmount: event.amount,
        receiveAmount: state.receiveAmount ?? 0,
        mode: ConversionMode.send,
        currentRate: currentRate,
        conversionResult: null,
      ),
    );

    // Déclencher la conversion auto
    if (event.amount > 0) {
      add(const ConversionConvertAuto(mode: ConversionMode.send));
    }
  }

  /// Mettre à jour le montant à recevoir
  Future<void> _onUpdateReceiveAmount(
    ConversionUpdateReceiveAmount event,
    Emitter<ConversionState> emit,
  ) async {
    // ✅ CORRECTION: Accepter aussi ConversionConverted
    if (!state.isReady) {
      return;
    }

    final currencies = state.currencies!;
    final fromCurrency = state.fromCurrency!;
    final toCurrency = state.toCurrency!;
    final currentRate = state.currentRate;

    emit(
      ConversionState.loaded(
        currencies: currencies,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        sendAmount: state.sendAmount ?? 0,
        receiveAmount: event.amount,
        mode: ConversionMode.receive,
        currentRate: currentRate,
        conversionResult: null,
      ),
    );

    // Déclencher la conversion auto
    if (event.amount > 0) {
      add(const ConversionConvertAuto(mode: ConversionMode.receive));
    }
  }

  /// Réinitialiser la conversion
  Future<void> _onReset(
    ConversionReset event,
    Emitter<ConversionState> emit,
  ) async {
    if (!state.isReady) {
      return;
    }

    final currencies = state.currencies!;
    final fromCurrency = state.fromCurrency!;
    final toCurrency = state.toCurrency!;

    emit(
      ConversionState.loaded(
        currencies: currencies,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        sendAmount: 0,
        receiveAmount: 0,
        mode: ConversionMode.send,
        conversionResult: null,
      ),
    );
  }

  /// Charger le taux de change actuel
  Future<void> _onLoadExchangeRate(
    ConversionLoadExchangeRate event,
    Emitter<ConversionState> emit,
  ) async {
    if (!state.isReady) {
      return;
    }

    final fromCurrency = state.fromCurrency;
    final toCurrency = state.toCurrency;

    if (fromCurrency == null || toCurrency == null) {
      return;
    }

    try {
      final rateInfo = await _exchangeRateRepository.getExchangeRateInfo(
        fromCurrency: fromCurrency.code,
        toCurrency: toCurrency.code,
      );

      // ✅ Vérifier avant d'émettre
      if (emit.isDone) {
        return;
      }

      if (!state.isReady) {
        return;
      }

      // Récupérer les données actuelles
      final currencies = state.currencies!;
      final sendAmount = state.sendAmount ?? 0;
      final receiveAmount = state.receiveAmount ?? 0;
      final mode = state.mode ?? ConversionMode.send;
      final result = state.result;

      // Émettre selon l'état actuel
      if (state is ConversionConverted) {
        emit(
          ConversionState.converted(
            currencies: currencies,
            fromCurrency: fromCurrency,
            toCurrency: toCurrency,
            sendAmount: sendAmount,
            receiveAmount: receiveAmount,
            conversionResult: result!,
            currentRate: rateInfo.rate,
            mode: mode,
          ),
        );
      } else {
        emit(
          ConversionState.loaded(
            currencies: currencies,
            fromCurrency: fromCurrency,
            toCurrency: toCurrency,
            sendAmount: sendAmount,
            receiveAmount: receiveAmount,
            mode: mode,
            currentRate: rateInfo.rate,
          ),
        );
      }
    } catch (e) {
      debugPrint('Load exchange rate error: $e');
    }
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    debugPrint('ConversionBloc closed');
    return super.close();
  }
}
