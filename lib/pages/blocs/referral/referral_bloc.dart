import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/referral_models.dart';
import '../../../data/repositories/referral_repository.dart';

part 'referral_event.dart';
part 'referral_state.dart';
part 'referral_bloc.freezed.dart';

// =============================================================================
// BLOC
// =============================================================================

class ReferralBloc extends Bloc<ReferralEvent, ReferralState> {
  final ReferralRepository _repository;

  ReferralBloc({required ReferralRepository referralRepository})
    : _repository = referralRepository,
      super(const ReferralState.initial()) {
    on<_Load>(_onLoad);
    on<_Refresh>(_onRefresh);
    on<_CheckCode>(_onCheckCode);
    on<_ResetCodeCheck>(_onResetCodeCheck);
  }

  Future<void> _onLoad(_Load event, Emitter<ReferralState> emit) async {
    emit(const ReferralState.loading());
    try {
      final results = await Future.wait([
        _repository.getMyCode(),
        _repository.getMyStats(),
        _repository.getMyRewards(),
      ]);

      emit(
        ReferralState.loaded(
          myCode: results[0] as MyReferralCode,
          stats: results[1] as ReferralStats,
          availableRewards: results[2] as List<ReferralReward>,
        ),
      );
    } catch (e) {
      emit(ReferralState.error(e.toString()));
    }
  }

  Future<void> _onRefresh(_Refresh event, Emitter<ReferralState> emit) async {
    // Refresh silencieux (pas de loading)
    try {
      final results = await Future.wait([
        _repository.getMyCode(),
        _repository.getMyStats(),
        _repository.getMyRewards(),
      ]);

      emit(
        ReferralState.loaded(
          myCode: results[0] as MyReferralCode,
          stats: results[1] as ReferralStats,
          availableRewards: results[2] as List<ReferralReward>,
        ),
      );
    } catch (_) {
      // Silencieux sur refresh
    }
  }

  Future<void> _onCheckCode(
    _CheckCode event,
    Emitter<ReferralState> emit,
  ) async {
    emit(const ReferralState.codeChecking());
    try {
      final result = await _repository.checkCode(event.code);
      emit(ReferralState.codeChecked(result));
    } catch (e) {
      emit(
        ReferralState.codeChecked(
          const ReferralCodeCheck(
            valid: false,
            message: 'Erreur de vérification',
          ),
        ),
      );
    }
  }

  void _onResetCodeCheck(_ResetCodeCheck event, Emitter<ReferralState> emit) {
    emit(const ReferralState.initial());
  }
}
