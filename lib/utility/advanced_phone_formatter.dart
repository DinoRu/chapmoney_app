import 'package:flutter/services.dart';
import '../data/models/country_models.dart';

// ============================================
// ADVANCED PHONE INPUT FORMATTER - VERSION AMÉLIORÉE
// ============================================

/// Formatter professionnel avec gestion intelligente du curseur
/// ✅ Limite strictement la saisie au format du pays
/// ✅ Affiche automatiquement +7 pour la Russie
class AdvancedPhoneFormatter extends TextInputFormatter {
  final CountryWithMethods country;
  final bool includeCountryCode;

  AdvancedPhoneFormatter({
    required this.country,
    this.includeCountryCode = false,
  });

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Si l'utilisateur efface tout, retourner vide
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Extraire uniquement les chiffres
    final digitsOnly = _extractDigits(newValue.text);

    // ✅ AMÉLIORATION: Obtenir la longueur exacte selon le pays
    final maxLength = _getMaxLength();

    // ✅ STRICTEMENT limiter au nombre de chiffres du pays
    if (digitsOnly.length > maxLength) {
      // Ne pas accepter plus de chiffres que nécessaire
      return oldValue;
    }

    final limitedDigits = digitsOnly;

    // Si aucun changement de chiffres, retourner l'ancienne valeur
    if (limitedDigits == _extractDigits(oldValue.text)) {
      return oldValue;
    }

    // Calculer la position du curseur AVANT le formatage
    final cursorPosition = _calculateCursorPosition(
      oldValue.text,
      newValue.text,
      newValue.selection.baseOffset,
    );

    // Formater le numéro
    final formatted = formatNumber(limitedDigits);

    // Calculer la nouvelle position du curseur APRÈS le formatage
    final newCursorPosition = _mapCursorPosition(
      limitedDigits,
      formatted,
      cursorPosition,
    );

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newCursorPosition),
    );
  }

  /// Obtenir la longueur maximale de chiffres selon le pays
  int _getMaxLength() {
    if (country.phoneLength != null) {
      return country.phoneLength!;
    }

    // Fallback basé sur le code pays
    switch (country.codeIso.toUpperCase()) {
      case 'CI': // Côte d'Ivoire
      case 'FR': // France
      case 'US': // USA
      case 'MA': // Maroc
      case 'DZ': // Algérie
      case 'GH': // Ghana
      case 'NG': // Nigeria
      case 'RU': // Russie
        return 10;

      case 'SN': // Sénégal
      case 'BY': // Bélarus
      case 'CM': // Cameroun
      case 'KE': // Kenya
        return 9;

      case 'BJ': // Bénin
      case 'ML': // Mali
      case 'BF': // Burkina Faso
      case 'TG': // Togo
      case 'NE': // Niger
      case 'TN': // Tunisie
        return 8;

      default:
        return 15; // Par défaut
    }
  }

  /// Extrait uniquement les chiffres d'une chaîne
  String _extractDigits(String text) {
    return text.replaceAll(RegExp(r'\D'), '');
  }

  /// Calcule la position du curseur en comptant les chiffres avant le curseur
  int _calculateCursorPosition(
    String oldText,
    String newText,
    int cursorOffset,
  ) {
    int digitCount = 0;
    final safeOffset = cursorOffset.clamp(0, newText.length);

    for (int i = 0; i < safeOffset; i++) {
      if (_isDigit(newText[i])) {
        digitCount++;
      }
    }

    return digitCount;
  }

  /// Map la position du curseur du texte non formaté au texte formaté
  int _mapCursorPosition(String digits, String formatted, int digitIndex) {
    if (digitIndex <= 0) return 0;
    if (digitIndex >= digits.length) return formatted.length;

    int digitsFound = 0;

    for (int i = 0; i < formatted.length; i++) {
      if (_isDigit(formatted[i])) {
        digitsFound++;
        if (digitsFound >= digitIndex) {
          // Placer le curseur après ce chiffre
          return i + 1;
        }
      }
    }

    return formatted.length;
  }

  /// Vérifie si un caractère est un chiffre
  bool _isDigit(String char) {
    if (char.isEmpty) return false;
    final code = char.codeUnitAt(0);
    return code >= 48 && code <= 57; // '0' à '9'
  }

  /// Formate le numéro selon le pays
  String formatNumber(String digits) {
    if (digits.isEmpty) return '';

    final countryCode = country.codeIso.toUpperCase();
    final prefix = includeCountryCode ? '${country.phoneCode} ' : '';

    switch (countryCode) {
      // CÔTE D'IVOIRE: 07 XX XX XX XX (10 chiffres)
      case 'CI':
        return prefix + _formatPattern(digits, [2, 2, 2, 2, 2]);

      // SÉNÉGAL: 77 XXX XX XX (9 chiffres)
      case 'SN':
        return prefix + _formatPattern(digits, [2, 3, 2, 2]);

      // FRANCE: 0X XX XX XX XX (10 chiffres)
      case 'FR':
        return prefix + _formatPattern(digits, [2, 2, 2, 2, 2]);

      // BÉNIN: XX XX XX XX (8 chiffres)
      case 'BJ':
        return prefix + _formatPattern(digits, [2, 2, 2, 2]);

      // MALI: XX XX XX XX (8 chiffres)
      case 'ML':
        return prefix + _formatPattern(digits, [2, 2, 2, 2]);

      // BURKINA FASO: XX XX XX XX (8 chiffres)
      case 'BF':
        return prefix + _formatPattern(digits, [2, 2, 2, 2]);

      // TOGO: XX XX XX XX (8 chiffres)
      case 'TG':
        return prefix + _formatPattern(digits, [2, 2, 2, 2]);

      // NIGER: XX XX XX XX (8 chiffres)
      case 'NE':
        return prefix + _formatPattern(digits, [2, 2, 2, 2]);

      // BÉLARUS: XX XXX XX XX (9 chiffres)
      case 'BY':
        return prefix + _formatPattern(digits, [2, 3, 2, 2]);

      // USA: (XXX) XXX-XXXX (10 chiffres)
      case 'US':
        return prefix + _formatUSNumber(digits);

      // RUSSIE: (XXX) XXX-XX-XX (10 chiffres) - Préfixe +7 séparé
      case 'RU':
        return prefix + _formatRUNumber(digits);

      // MAROC: 0XXX-XXXXXX (10 chiffres)
      case 'MA':
        return prefix + _formatPattern(digits, [4, 6]);

      // TUNISIE: XX XXX XXX (8 chiffres)
      case 'TN':
        return prefix + _formatPattern(digits, [2, 3, 3]);

      // ALGÉRIE: 0XXX XX XX XX (10 chiffres)
      case 'DZ':
        return prefix + _formatPattern(digits, [4, 2, 2, 2]);

      // CAMEROUN: X XX XX XX XX (9 chiffres)
      case 'CM':
        return prefix + _formatPattern(digits, [1, 2, 2, 2, 2]);

      // GHANA: XXX XXX XXXX (10 chiffres)
      case 'GH':
        return prefix + _formatPattern(digits, [3, 3, 4]);

      // NIGERIA: XXX XXX XXXX (10 chiffres)
      case 'NG':
        return prefix + _formatPattern(digits, [3, 3, 4]);

      // KENYA: XXX XXXXXX (9 chiffres)
      case 'KE':
        return prefix + _formatPattern(digits, [3, 6]);

      // Format par défaut: groupes de 2
      default:
        return prefix + _formatPattern(digits, [2, 2, 2, 2, 2]);
    }
  }

  /// Formate selon un pattern de groupes
  String _formatPattern(String digits, List<int> pattern) {
    final buffer = StringBuffer();
    int digitIndex = 0;

    for (final groupSize in pattern) {
      if (digitIndex >= digits.length) break;

      if (buffer.isNotEmpty) buffer.write(' ');

      final endIndex = (digitIndex + groupSize).clamp(0, digits.length);
      buffer.write(digits.substring(digitIndex, endIndex));
      digitIndex = endIndex;

      if (digitIndex >= digits.length) break;
    }

    // Ajouter les chiffres restants s'il y en a
    if (digitIndex < digits.length) {
      if (buffer.isNotEmpty) buffer.write(' ');
      buffer.write(digits.substring(digitIndex));
    }

    return buffer.toString();
  }

  /// Format spécial USA: (XXX) XXX-XXXX
  String _formatUSNumber(String digits) {
    if (digits.length <= 3) {
      return digits;
    } else if (digits.length <= 6) {
      return '(${digits.substring(0, 3)}) ${digits.substring(3)}';
    } else {
      final areaCode = digits.substring(0, 3);
      final prefix = digits.substring(3, 6);
      final lineNumber = digits.substring(6);
      return '($areaCode) $prefix-$lineNumber';
    }
  }

  /// Format spécial Russie: (XXX) XXX-XX-XX
  String _formatRUNumber(String digits) {
    if (digits.length <= 3) {
      return digits;
    } else if (digits.length <= 6) {
      return '(${digits.substring(0, 3)}) ${digits.substring(3)}';
    } else if (digits.length <= 8) {
      return '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6)}';
    } else {
      final areaCode = digits.substring(0, 3);
      final prefix = digits.substring(3, 6);
      final part1 = digits.substring(6, 8);
      final part2 = digits.substring(8);
      return '($areaCode) $prefix-$part1-$part2';
    }
  }
}

// ============================================
// PHONE VALIDATOR
// ============================================

class PhoneNumberValidator {
  /// Valide un numéro de téléphone selon le pays
  static String? validate(String? value, CountryWithMethods country) {
    if (value == null || value.isEmpty) {
      return 'Le numéro de téléphone est requis';
    }

    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    // ✅ Utiliser la longueur exacte du pays
    final expectedLength = _getExpectedLength(country);

    // Vérifier la longueur
    if (digitsOnly.length != expectedLength) {
      return 'Le numéro doit contenir $expectedLength chiffres';
    }

    // Validations spécifiques par pays
    final validationError = _validateByCountry(digitsOnly, country.codeIso);
    if (validationError != null) {
      return validationError;
    }

    // Valider avec regex si disponible
    if (country.phonePattern != null) {
      final pattern = RegExp(country.phonePattern!);
      if (!pattern.hasMatch(digitsOnly)) {
        return 'Format de numéro invalide';
      }
    }

    return null;
  }

  /// Obtenir la longueur attendue pour le pays
  static int _getExpectedLength(CountryWithMethods country) {
    if (country.phoneLength != null) {
      return country.phoneLength!;
    }

    // Fallback basé sur le code pays
    switch (country.codeIso.toUpperCase()) {
      case 'CI':
      case 'FR':
      case 'US':
      case 'MA':
      case 'DZ':
      case 'GH':
      case 'NG':
      case 'RU':
        return 10;
      case 'SN':
      case 'BY':
      case 'CM':
      case 'KE':
        return 9;
      case 'BJ':
      case 'ML':
      case 'BF':
      case 'TG':
      case 'NE':
      case 'TN':
        return 8;
      default:
        return 10;
    }
  }

  /// Validations spécifiques par pays
  static String? _validateByCountry(String digits, String countryCode) {
    switch (countryCode.toUpperCase()) {
      case 'CI':
        // Côte d'Ivoire: doit commencer par 0 ou 5,6,7,8,9
        if (!RegExp(r'^[05-9]').hasMatch(digits)) {
          return 'Le numéro doit commencer par 0 ou 5-9';
        }
        break;

      case 'SN':
        // Sénégal: doit commencer par 7
        if (!digits.startsWith('7')) {
          return 'Le numéro doit commencer par 7';
        }
        break;

      case 'FR':
        // France: doit commencer par 0
        if (!digits.startsWith('0')) {
          return 'Le numéro doit commencer par 0';
        }
        break;

      case 'BJ':
        // Bénin: commence généralement par 4, 5, 6, 9
        if (!RegExp(r'^[4-69]').hasMatch(digits)) {
          return 'Le numéro doit commencer par 4, 5, 6 ou 9';
        }
        break;

      case 'ML':
        // Mali: commence par 2, 4, 5, 6, 7, 8, 9
        if (!RegExp(r'^[2-9]').hasMatch(digits)) {
          return 'Format de numéro invalide';
        }
        break;

      case 'US':
        // USA: area code ne doit pas commencer par 0 ou 1
        if (digits.length >= 1 && RegExp(r'^[01]').hasMatch(digits)) {
          return 'Le numéro ne peut pas commencer par 0 ou 1';
        }
        break;
    }

    return null;
  }

  /// Obtenir le numéro complet international
  static String getInternationalNumber(
    String localNumber,
    CountryWithMethods country,
  ) {
    final digitsOnly = localNumber.replaceAll(RegExp(r'\D'), '');
    final phoneCode = country.phoneCode?.replaceAll('+', '') ?? '';

    // Si le numéro commence déjà par l'indicatif, ne pas le dupliquer
    if (digitsOnly.startsWith(phoneCode)) {
      return '+$digitsOnly';
    }

    return '+$phoneCode$digitsOnly';
  }

  /// Extraire uniquement les chiffres
  static String getDigitsOnly(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }

  /// Formater pour l'affichage
  static String formatForDisplay(String phone, CountryWithMethods country) {
    final digitsOnly = getDigitsOnly(phone);
    final formatter = AdvancedPhoneFormatter(
      country: country,
      includeCountryCode: true,
    );

    return formatter.formatNumber(digitsOnly);
  }
}

// ============================================
// PHONE CONFIG HELPER
// ============================================

class PhoneConfig {
  final CountryWithMethods country;

  PhoneConfig(this.country);

  /// Obtenir le formatter
  AdvancedPhoneFormatter get formatter =>
      AdvancedPhoneFormatter(country: country, includeCountryCode: false);

  /// Obtenir le hint text
  String get hintText {
    if (country.phoneDisplayFormat != null) {
      return country.phoneDisplayFormat!;
    }

    // Générer un hint basé sur le format du pays
    final countryCode = country.codeIso.toUpperCase();

    switch (countryCode) {
      case 'CI':
        return '07 12 34 56 78';
      case 'SN':
        return '77 123 45 67';
      case 'FR':
        return '06 12 34 56 78';
      case 'BJ':
      case 'ML':
      case 'BF':
      case 'TG':
      case 'NE':
        return '12 34 56 78';
      case 'US':
        return '(555) 123-4567';
      case 'RU':
        return '(912) 345-67-89';
      case 'MA':
        return '0612-345678';
      default:
        final length = getExpectedLength();
        return List.generate(length, (i) => 'X').join();
    }
  }

  /// Obtenir la longueur attendue
  int getExpectedLength() {
    if (country.phoneLength != null) {
      return country.phoneLength!;
    }

    switch (country.codeIso.toUpperCase()) {
      case 'CI':
      case 'FR':
      case 'US':
      case 'MA':
      case 'DZ':
      case 'GH':
      case 'NG':
      case 'RU':
        return 10;
      case 'SN':
      case 'BY':
      case 'CM':
      case 'KE':
        return 9;
      case 'BJ':
      case 'ML':
      case 'BF':
      case 'TG':
      case 'NE':
      case 'TN':
        return 8;
      default:
        return 10;
    }
  }

  /// Obtenir le préfixe
  String get prefix => country.phoneCode ?? '';

  /// Obtenir la longueur max du champ (avec espaces et caractères spéciaux)
  int get maxLength {
    final baseLength = getExpectedLength();
    // Ajouter de l'espace pour les séparateurs
    return baseLength + (baseLength ~/ 2) + 5;
  }

  /// Valider le numéro
  String? validate(String? value) {
    return PhoneNumberValidator.validate(value, country);
  }

  /// Obtenir un exemple de numéro valide
  String get exampleNumber {
    final countryCode = country.codeIso.toUpperCase();

    switch (countryCode) {
      case 'CI':
        return '0712345678';
      case 'SN':
        return '771234567';
      case 'FR':
        return '0612345678';
      case 'BJ':
        return '97123456';
      case 'ML':
        return '76123456';
      case 'US':
        return '5551234567';
      case 'RU':
        return '9123456789';
      default:
        final length = getExpectedLength();
        return List.generate(length, (i) => '1').join();
    }
  }
}
