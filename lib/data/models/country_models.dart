import 'package:chapmoney/data/models/finance_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_models.freezed.dart';
part 'country_models.g.dart';

// ============================================
// COUNTRY WITH METHODS
// ============================================

@freezed
class CountryWithMethods with _$CountryWithMethods {
  const factory CountryWithMethods({
    required String id,
    required String name,
    @JsonKey(name: 'code_iso') required String codeIso,
    @JsonKey(name: 'can_send') required bool canSend,
    @JsonKey(name: 'phone_pattern') String? phonePattern, // ← Ajouté !
    Currency? currency,
    @JsonKey(name: 'payment_types') @Default([]) List<PaymentType> paymentTypes,
    @JsonKey(name: 'receiving_types')
    @Default([])
    List<ReceivingType> receivingTypes,
  }) = _CountryWithMethods;

  factory CountryWithMethods.fromJson(Map<String, dynamic> json) =>
      _$CountryWithMethodsFromJson(json);

  const CountryWithMethods._();

  String get flagEmoji => codeIso.toFlagEmoji;

  /// Obtenir l'indicatif téléphonique du pays
  String? get phoneCode {
    // Map des codes pays → indicatifs (peut être étendu)
    final phoneCodeMap = {
      'BJ': '+229', // Bénin
      'BY': '+375', // Biélorussie
      'SN': '+221', // Sénégal
      'CI': '+225', // Côte d'Ivoire
      'FR': '+33', // France
      'US': '+1', // USA
      'GB': '+44', // UK
      'DE': '+49', // Allemagne
      'ES': '+34', // Espagne
      'IT': '+39', // Italie
      'ML': '+223', // Mali
      'BF': '+226', // Burkina Faso
      'TG': '+228', // Togo
      'NE': '+227', // Niger
      'MR': '+222', // Mauritanie
      'GN': '+224', // Guinée
      'MA': '+212', // Maroc
      'DZ': '+213', // Algérie
      'TN': '+216', // Tunisie
      'EG': '+20', // Égypte
      'RU': '+7', // Russie
    };
    return phoneCodeMap[codeIso.toUpperCase()];
  }

  /// Obtenir le format d'affichage du téléphone (ex: "XX XX XX XX")
  String? get phoneDisplayFormat {
    // Patterns de formatage par pays
    final formatMap = {
      'BJ': 'XX XX XX XX', // 8 chiffres
      'BY': 'XX XXX XX XX', // 9 chiffres
      'SN': 'XX XXX XX XX', // 9 chiffres
      'CI': 'XX XX XX XX XX', // 10 chiffres
      'FR': 'X XX XX XX XX', // 9 chiffres (après 0)
      'US': '(XXX) XXX-XXXX', // 10 chiffres
      'ML': 'XX XX XX XX', // 8 chiffres
      'BF': 'XX XX XX XX', // 8 chiffres
      'TG': 'XX XX XX XX', // 8 chiffres
      'NE': 'XX XX XX XX', // 8 chiffres
    };
    return formatMap[codeIso.toUpperCase()];
  }

  /// Longueur attendue du numéro (sans indicatif)
  int? get phoneLength {
    if (phonePattern == null) return null;

    // Extraire la longueur du pattern regex
    // Ex: "^\\d{8}$" → 8, "^\\d{9}$" → 9
    final match = RegExp(r'\\d\{(\d+)\}').firstMatch(phonePattern!);
    if (match != null) {
      return int.tryParse(match.group(1)!);
    }

    return null;
  }
}

// ============================================
// PAYMENT TYPE
// ============================================

@freezed
class PaymentType with _$PaymentType {
  const factory PaymentType({
    required String id,
    required String type,
    @JsonKey(name: 'owner_full_name') required String ownerFullName,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'account_number') String? accountNumber,
    @JsonKey(name: 'country_id') required String countryId,
  }) = _PaymentType;

  factory PaymentType.fromJson(Map<String, dynamic> json) =>
      _$PaymentTypeFromJson(json);
}

// ============================================
// RECEIVING TYPE
// ============================================

@freezed
class ReceivingType with _$ReceivingType {
  const factory ReceivingType({
    required String id,
    required String type,
    @JsonKey(name: 'country_id') required String countryId,
  }) = _ReceivingType;

  factory ReceivingType.fromJson(Map<String, dynamic> json) =>
      _$ReceivingTypeFromJson(json);
}

extension CountryCodeExtensions on String {
  /// Convertit un code pays (ex: "CI", "FR") en emoji drapeau
  String get toFlagEmoji {
    if (length != 2) return '🏳️';
    final countryCode = toUpperCase();
    final firstLetter = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final secondLetter = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;

    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }

  /// Vérifie si le code pays est valide pour générer un drapeau
  bool get isValidCountryCode {
    if (length != 2) return false;
    final code = toUpperCase();
    return code.codeUnitAt(0) >= 65 &&
        code.codeUnitAt(0) <= 90 &&
        code.codeUnitAt(1) >= 65 &&
        code.codeUnitAt(1) <= 90;
  }
}
