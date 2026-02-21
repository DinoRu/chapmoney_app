import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../data/models/country_models.dart';
import '../../../data/repositories/country_repository.dart';
import '../../../data/repositories/exchange_rate_repository.dart';
import '../../../data/services/transfer_pref_services.dart';

part 'transfer_event.dart';
part 'transfer_state.dart';
part 'transfer_bloc.freezed.dart';

/// Mode de conversion
enum TransferConversionMode { send, receive }

class TransferBloc extends Bloc<TransferEvent, TransferState> {
  final CountryRepository _countryRepository;
  final ExchangeRateRepository _exchangeRateRepository;
  final TransferPreferencesService _preferences;

  Timer? _debounceTimer;
  static const _debounceDuration = Duration(milliseconds: 800);
  static const _feesPercentage = 0.02;

  TransferConversionMode _currentMode = TransferConversionMode.send;

  /// ✅ Snapshot du dernier état Ready avant Validated
  /// Permet de tout restaurer quand l'user revient en arrière
  Ready? _lastReadyState;

  TransferBloc({
    required CountryRepository countryRepository,
    required ExchangeRateRepository exchangeRateRepository,
    required TransferPreferencesService preferencesService,
  }) : _countryRepository = countryRepository,
       _exchangeRateRepository = exchangeRateRepository,
       _preferences = preferencesService,
       super(const TransferState.initial()) {
    on<TransferEvent>((event, emit) async {
      await event.map(
        initialize: (e) => _onInitialize(e, emit),
        updateSendCountry: (e) => _onUpdateSendCountry(e, emit),
        updateReceiveCountry: (e) => _onUpdateReceiveCountry(e, emit),
        updateSendAmount: (e) => _onUpdateSendAmount(e, emit),
        updateReceiveAmount: (e) => _onUpdateReceiveAmount(e, emit),
        toggleIncludeFees: (e) => _onToggleIncludeFees(e, emit),
        selectPaymentMethod: (e) => _onSelectPaymentMethod(e, emit),
        selectReceivingMethod: (e) => _onSelectReceivingMethod(e, emit),
        updateRecipientFirstName: (e) => _onUpdateRecipientFirstName(e, emit),
        updateRecipientLastName: (e) => _onUpdateRecipientLastName(e, emit),
        updateRecipientPhone: (e) => _onUpdateRecipientPhone(e, emit),
        validateAndContinue: (e) => _onValidateAndContinue(e, emit),
        reset: (e) => _onReset(e, emit),
        restoreReady: (e) => _onRestoreReady(e, emit),
      );
    });
  }

  // ============================================
  // INITIALIZE
  // ============================================

  Future<void> _onInitialize(
    _Initialize event,
    Emitter<TransferState> emit,
  ) async {
    try {
      emit(const TransferState.loading());

      final countries = await _countryRepository.getCountriesWithMethods();

      if (countries.isEmpty) {
        emit(const TransferState.error('Aucun pays disponible'));
        return;
      }

      final sendCountries = countries.where((c) => c.canSend).toList();

      if (sendCountries.isEmpty) {
        emit(const TransferState.error('Aucun pays d\'envoi disponible'));
        return;
      }

      final sendCountry = _resolveCountry(
        savedId: _preferences.savedSendCountryId,
        candidates: sendCountries,
        fallback: sendCountries.first,
      );

      final receiveCountry = _resolveCountry(
        savedId: _preferences.savedReceiveCountryId,
        candidates: countries,
        fallback: countries.firstWhere(
          (c) => c.id != sendCountry.id,
          orElse: () => countries.first,
        ),
      );

      double exchangeRate = 1.0;
      if (sendCountry.currency != null && receiveCountry.currency != null) {
        try {
          final rateInfo = await _exchangeRateRepository.getExchangeRateInfo(
            fromCurrency: sendCountry.currency!.code,
            toCurrency: receiveCountry.currency!.code,
          );
          exchangeRate = rateInfo.rate;
        } catch (e) {
          debugPrint('Error loading exchange rate: $e');
        }
      }

      // ✅ Reset du snapshot lors d'un vrai initialize
      _lastReadyState = null;

      emit(
        TransferState.ready(
          countries: countries,
          sendCountry: sendCountry,
          receiveCountry: receiveCountry,
          sendAmount: 0,
          receiveAmount: 0,
          includeFees: true,
          fees: 0,
          exchangeRate: exchangeRate,
        ),
      );
    } on ApiException catch (e) {
      debugPrint('Initialize error: $e');
      emit(TransferState.error(e.message));
    } catch (e) {
      debugPrint('Unexpected initialize error: $e');
      emit(const TransferState.error('Impossible d\'initialiser le transfert'));
    }
  }

  CountryWithMethods _resolveCountry({
    required String? savedId,
    required List<CountryWithMethods> candidates,
    required CountryWithMethods fallback,
  }) {
    if (savedId == null) return fallback;

    try {
      return candidates.firstWhere((c) => c.id == savedId);
    } catch (_) {
      return fallback;
    }
  }

  // ============================================
  // ✅ RESTORE READY — Le fix principal
  // ============================================

  /// Restaure l'état Ready sauvegardé (Validated → Ready)
  /// Appelé quand l'user revient de la preview page sans compléter
  Future<void> _onRestoreReady(
    _RestoreReady event,
    Emitter<TransferState> emit,
  ) async {
    if (_lastReadyState != null) {
      emit(_lastReadyState!.copyWith(errorMessage: null));
      debugPrint('✅ État Ready restauré — montants et données intacts');
    } else {
      // Pas de snapshot → fallback sur initialize
      debugPrint('⚠️ Pas de snapshot, réinitialisation');
      add(const TransferEvent.initialize());
    }
  }

  // ============================================
  // COUNTRY UPDATES
  // ============================================

  Future<void> _onUpdateSendCountry(
    _UpdateSendCountry event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    await _preferences.saveSendCountryId(event.country.id);

    emit(
      currentState.copyWith(
        sendCountry: event.country,
        selectedPaymentMethod: null,
      ),
    );

    await _loadExchangeRate(emit);

    final stateAfterRate = state;
    if (stateAfterRate is Ready && stateAfterRate.sendAmount > 0) {
      await _performConversion(
        emit,
        stateAfterRate.sendAmount,
        mode: TransferConversionMode.send,
      );
    }
  }

  Future<void> _onUpdateReceiveCountry(
    _UpdateReceiveCountry event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    await _preferences.saveReceiveCountryId(event.country.id);

    emit(
      currentState.copyWith(
        receiveCountry: event.country,
        selectedReceivingMethod: null,
      ),
    );

    await _loadExchangeRate(emit);

    final stateAfterRate = state;
    if (stateAfterRate is Ready && stateAfterRate.sendAmount > 0) {
      await _performConversion(
        emit,
        stateAfterRate.sendAmount,
        mode: TransferConversionMode.send,
      );
    }
  }

  // ============================================
  // AMOUNT UPDATES
  // ============================================

  Future<void> _onUpdateSendAmount(
    _UpdateSendAmount event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    _currentMode = TransferConversionMode.send;

    emit(currentState.copyWith(sendAmount: event.amount));

    _debounceTimer?.cancel();

    if (event.amount <= 0) {
      emit(currentState.copyWith(sendAmount: 0, receiveAmount: 0, fees: 0));
      return;
    }

    final completer = Completer<void>();
    _debounceTimer = Timer(_debounceDuration, () {
      completer.complete();
    });

    await completer.future;

    if (!emit.isDone && state is Ready) {
      await _performConversion(
        emit,
        event.amount,
        mode: TransferConversionMode.send,
      );
    }
  }

  Future<void> _onUpdateReceiveAmount(
    _UpdateReceiveAmount event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    _currentMode = TransferConversionMode.receive;

    emit(currentState.copyWith(receiveAmount: event.amount));

    _debounceTimer?.cancel();

    if (event.amount <= 0) {
      emit(currentState.copyWith(sendAmount: 0, receiveAmount: 0, fees: 0));
      return;
    }

    final completer = Completer<void>();
    _debounceTimer = Timer(_debounceDuration, () {
      completer.complete();
    });

    await completer.future;

    if (!emit.isDone && state is Ready) {
      await _performConversion(
        emit,
        event.amount,
        mode: TransferConversionMode.receive,
      );
    }
  }

  // ============================================
  // OPTIONS
  // ============================================

  Future<void> _onToggleIncludeFees(
    _ToggleIncludeFees event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    emit(currentState.copyWith(includeFees: !currentState.includeFees));

    final newState = state as Ready;
    if (newState.sendAmount > 0) {
      await _performConversion(
        emit,
        newState.sendAmount,
        mode: TransferConversionMode.send,
      );
    }
  }

  Future<void> _onSelectPaymentMethod(
    _SelectPaymentMethod event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;
    emit((state as Ready).copyWith(selectedPaymentMethod: event.paymentMethod));
  }

  Future<void> _onSelectReceivingMethod(
    _SelectReceivingMethod event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;
    emit(
      (state as Ready).copyWith(selectedReceivingMethod: event.receivingMethod),
    );
  }

  // ============================================
  // RECIPIENT
  // ============================================

  Future<void> _onUpdateRecipientFirstName(
    _UpdateRecipientFirstName event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;
    emit((state as Ready).copyWith(recipientFirstName: event.firstName));
  }

  Future<void> _onUpdateRecipientLastName(
    _UpdateRecipientLastName event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;
    emit((state as Ready).copyWith(recipientLastName: event.lastName));
  }

  Future<void> _onUpdateRecipientPhone(
    _UpdateRecipientPhone event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;
    emit((state as Ready).copyWith(recipientPhone: event.phone));
  }

  // ============================================
  // VALIDATE
  // ============================================

  Future<void> _onValidateAndContinue(
    _ValidateAndContinue event,
    Emitter<TransferState> emit,
  ) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    final errors = <String>[];

    if (currentState.sendAmount <= 0) {
      errors.add('Veuillez entrer un montant à envoyer');
    }

    if (currentState.selectedPaymentMethod == null) {
      errors.add('Veuillez sélectionner une méthode de paiement');
    }

    if (currentState.selectedReceivingMethod == null) {
      errors.add('Veuillez sélectionner une méthode de réception');
    }

    if (currentState.recipientFirstName.trim().isEmpty) {
      errors.add('Veuillez entrer le nom du destinataire');
    }

    if (currentState.recipientPhone.trim().isEmpty) {
      errors.add('Veuillez entrer le numéro de téléphone du destinataire');
    }

    if (errors.isNotEmpty) {
      emit(currentState.copyWith(errorMessage: errors.join('\n')));
      return;
    }

    // ✅ SNAPSHOT avant de quitter Ready
    _lastReadyState = currentState;

    await _preferences.saveCountries(
      sendCountryId: currentState.sendCountry.id,
      receiveCountryId: currentState.receiveCountry.id,
    );

    emit(
      TransferState.validated(
        sendCountry: currentState.sendCountry,
        receiveCountry: currentState.receiveCountry,
        sendAmount: currentState.sendAmount,
        receiveAmount: currentState.receiveAmount,
        includeFees: currentState.includeFees,
        fees: currentState.fees,
        exchangeRate: currentState.exchangeRate,
        selectedPaymentMethod: currentState.selectedPaymentMethod!,
        selectedReceivingMethod: currentState.selectedReceivingMethod!,
        recipientFirstName: currentState.recipientFirstName.trim(),
        recipientLastName: currentState.recipientLastName.trim(),
        recipientPhone: currentState.recipientPhone.trim(),
      ),
    );
  }

  // ============================================
  // RESET
  // ============================================

  Future<void> _onReset(_Reset event, Emitter<TransferState> emit) async {
    _lastReadyState = null;
    emit(const TransferState.initial());
    add(const TransferEvent.initialize());
  }

  // ============================================
  // CONVERSION HELPERS
  // ============================================

  Future<void> _loadExchangeRate(Emitter<TransferState> emit) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    if (currentState.sendCountry.currency == null ||
        currentState.receiveCountry.currency == null) {
      return;
    }

    try {
      final rateInfo = await _exchangeRateRepository.getExchangeRateInfo(
        fromCurrency: currentState.sendCountry.currency!.code,
        toCurrency: currentState.receiveCountry.currency!.code,
      );

      if (!emit.isDone && state is Ready) {
        emit((state as Ready).copyWith(exchangeRate: rateInfo.rate));
      }
    } catch (e) {
      debugPrint('Error loading exchange rate: $e');
    }
  }

  Future<void> _performConversion(
    Emitter<TransferState> emit,
    double amount, {
    required TransferConversionMode mode,
  }) async {
    if (state is! Ready) return;

    final currentState = state as Ready;

    if (currentState.sendCountry.currency == null ||
        currentState.receiveCountry.currency == null) {
      return;
    }

    try {
      final result = mode == TransferConversionMode.send
          ? await _exchangeRateRepository.convertSendAmount(
              fromCurrency: currentState.sendCountry.currency!.code,
              toCurrency: currentState.receiveCountry.currency!.code,
              sendAmount: amount,
            )
          : await _exchangeRateRepository.convertReceiveAmount(
              fromCurrency: currentState.sendCountry.currency!.code,
              toCurrency: currentState.receiveCountry.currency!.code,
              receiveAmount: amount,
            );

      double fees = 0;
      if (currentState.includeFees) {
        fees = result.sendAmount * _feesPercentage;
      }

      if (!emit.isDone && state is Ready) {
        emit(
          (state as Ready).copyWith(
            sendAmount: result.sendAmount,
            receiveAmount: result.receiveAmount,
            exchangeRate: result.exchangeRate,
            fees: fees,
            errorMessage: null,
          ),
        );
      }
    } on ApiException catch (e) {
      debugPrint('Conversion error: $e');
      if (!emit.isDone && state is Ready) {
        emit((state as Ready).copyWith(errorMessage: e.message));
      }
    } catch (e) {
      debugPrint('Unexpected conversion error: $e');
    }
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    debugPrint('TransferBloc closed');
    return super.close();
  }
}
