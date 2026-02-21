import 'package:shared_preferences/shared_preferences.dart';

/// Service pour persister les préférences de transfert localement.
///
/// Sauvegarde les pays d'envoi/réception sélectionnés par l'utilisateur
/// pour les restaurer à la réouverture de l'app ou au retour sur la page.
class TransferPreferencesService {
  static const _keySendCountryId = 'transfer_send_country_id';
  static const _keyReceiveCountryId = 'transfer_receive_country_id';

  final SharedPreferences _prefs;

  TransferPreferencesService({required SharedPreferences prefs})
    : _prefs = prefs;

  // ============================================
  // READ
  // ============================================

  String? get savedSendCountryId => _prefs.getString(_keySendCountryId);
  String? get savedReceiveCountryId => _prefs.getString(_keyReceiveCountryId);

  // ============================================
  // WRITE
  // ============================================

  Future<void> saveSendCountryId(String id) =>
      _prefs.setString(_keySendCountryId, id);

  Future<void> saveReceiveCountryId(String id) =>
      _prefs.setString(_keyReceiveCountryId, id);

  /// Sauvegarde les deux pays en une seule fois
  Future<void> saveCountries({
    required String sendCountryId,
    required String receiveCountryId,
  }) async {
    await Future.wait([
      saveSendCountryId(sendCountryId),
      saveReceiveCountryId(receiveCountryId),
    ]);
  }

  // ============================================
  // CLEAR
  // ============================================

  Future<void> clear() async {
    await Future.wait([
      _prefs.remove(_keySendCountryId),
      _prefs.remove(_keyReceiveCountryId),
    ]);
  }
}
