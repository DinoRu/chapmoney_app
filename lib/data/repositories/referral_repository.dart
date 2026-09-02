import 'package:chapmoney/core/api/api_client.dart';

import '../models/referral_models.dart';

class ReferralRepository {
  final ApiClient _apiClient;
  ReferralRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  /// Mon code de parrainage + message de partage
  Future<MyReferralCode> getMyCode() async {
    final response = await _apiClient.get('/referral/my-code');
    return MyReferralCode.fromJson(response.data);
  }

  /// Vérifier un code de parrainage (formulaire inscription)
  Future<ReferralCodeCheck> checkCode(String code) async {
    final response = await _apiClient.get(
      '/referral/check/${code.toUpperCase()}',
    );
    return ReferralCodeCheck.fromJson(response.data);
  }

  /// Stats de parrainage (page profil)
  Future<ReferralStats> getMyStats() async {
    final response = await _apiClient.get('/referral/stats');
    return ReferralStats.fromJson(response.data);
  }

  /// Rewards disponibles (pour afficher le badge/discount)
  Future<List<ReferralReward>> getMyRewards() async {
    final response = await _apiClient.get('/referral/rewards');
    final list = response.data as List;
    return list.map((e) => ReferralReward.fromJson(e)).toList();
  }
}
