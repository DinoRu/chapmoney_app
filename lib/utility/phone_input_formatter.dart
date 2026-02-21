import 'package:flutter/services.dart';
import '../data/models/country_models.dart';

// ============================================
// PHONE INPUT FORMATTER
// ============================================

/// Formate automatiquement le numéro de téléphone pendant la saisie

class PhoneInputFormatter extends TextInputFormatter {
  final CountryWithMethods country;

  /// IMPORTANT :
  /// - Si ton TextField affiche déjà l'indicatif dans `prefix`,
  ///   alors NE FORMATE PAS avec +7 etc. (sinon double indicatif + curseur instable)
  final bool includeCountryPrefixInText;

  PhoneInputFormatter(this.country, {this.includeCountryPrefixInText = true});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // 1) Nombre de digits avant le curseur (dans newValue)
    final digitsBeforeCursor = _countDigitsBeforeCursor(
      newValue.text,
      newValue.selection.baseOffset,
    );

    // 2) Garder uniquement les digits + limiter
    final maxDigits = country.phoneLength ?? 15;
    var digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length > maxDigits) {
      digitsOnly = digitsOnly.substring(0, maxDigits);
    }

    // 3) Formater
    final formatted = formatPhoneNumber(
      digitsOnly,
      country.codeIso,
      includePrefix: includeCountryPrefixInText,
    );

    // 4) Repositionner le curseur : retrouver la position correspondant à
    //    digitsBeforeCursor digits dans le texte formaté.
    final newCursor = _cursorOffsetForDigitsIndex(
      formatted,
      digitsBeforeCursor,
    );

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newCursor),
      composing: TextRange.empty,
    );
  }

  int _countDigitsBeforeCursor(String text, int cursorOffset) {
    final safeOffset = cursorOffset.clamp(0, text.length);
    var count = 0;
    for (var i = 0; i < safeOffset; i++) {
      if (_isDigit(text.codeUnitAt(i))) count++;
    }
    return count;
  }

  int _cursorOffsetForDigitsIndex(String formatted, int digitsIndex) {
    if (digitsIndex <= 0) return 0;

    var seen = 0;
    for (var i = 0; i < formatted.length; i++) {
      if (_isDigit(formatted.codeUnitAt(i))) {
        seen++;
        if (seen >= digitsIndex) {
          // curseur juste après ce digit
          return i + 1;
        }
      }
    }
    return formatted.length;
  }

  bool _isDigit(int charCode) => charCode >= 48 && charCode <= 57;

  String formatPhoneNumber(
    String digits,
    String countryCode, {
    bool includePrefix = false,
  }) {
    if (digits.isEmpty) return '';

    switch (countryCode.toUpperCase()) {
      // BJ, ML, BF, TG, NE: XX XX XX XX
      case 'BJ':
      case 'ML':
      case 'BF':
      case 'TG':
      case 'NE':
        return _formatPattern(digits, [2, 2, 2, 2]);

      // BY, SN: XX XXX XX XX
      case 'BY':
      case 'SN':
        return _formatPattern(digits, [2, 3, 2, 2]);

      // CI: XX XX XX XX XX
      case 'CI':
        return _formatPattern(digits, [2, 2, 2, 2, 2]);

      // FR: 0X XX XX XX XX (si commence par 0)
      case 'FR':
        if (digits.startsWith('0')) {
          return _formatPattern(digits, [
            2,
            2,
            2,
            2,
            2,
          ]); // 10 digits en FR avec 0
        }
        return _formatPattern(digits, [
          1,
          2,
          2,
          2,
          2,
        ]); // 9 digits sans 0 (rare)

      // US: (XXX) XXX-XXXX
      case 'US':
        if (digits.length <= 3) return digits;
        if (digits.length <= 6) {
          return '(${digits.substring(0, 3)}) ${digits.substring(3)}';
        }
        return '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6)}';

      // RU: (XXX) XXX-XX-XX
      // ⚠️ si ton TextField affiche déjà "+7" dans prefix, alors includePrefix=false
      case 'RU':
        if (digits.length <= 3) return digits;
        if (digits.length <= 6) {
          return '(${digits.substring(0, 3)}) ${digits.substring(3)}';
        }
        if (digits.length <= 8) {
          return '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6)}';
        }
        final local =
            '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6, 8)}-${digits.substring(8)}';
        return includePrefix ? '+7 $local' : local;

      default:
        return _formatPattern(digits, [2, 2, 2, 2, 2]);
    }
  }

  String _formatPattern(String digits, List<int> pattern) {
    final buffer = StringBuffer();
    var index = 0;

    for (final size in pattern) {
      if (index >= digits.length) break;
      if (buffer.isNotEmpty) buffer.write(' ');

      final end = (index + size).clamp(0, digits.length);
      buffer.write(digits.substring(index, end));
      index = end;
    }

    if (index < digits.length) {
      if (buffer.isNotEmpty) buffer.write(' ');
      buffer.write(digits.substring(index));
    }

    return buffer.toString();
  }
}

// ============================================
// PHONE VALIDATOR
// ============================================

class PhoneValidator {
  /// Valider un numéro de téléphone selon le pays
  static String? validate(String? value, CountryWithMethods country) {
    if (value == null || value.isEmpty) {
      return 'Le numéro de téléphone est requis';
    }

    // Retirer tous les caractères non-numériques
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    // Vérifier la longueur
    if (country.phoneLength != null) {
      if (digitsOnly.length != country.phoneLength) {
        return 'Le numéro doit contenir ${country.phoneLength} chiffres';
      }
    }

    // Valider avec le pattern regex si disponible
    if (country.phonePattern != null) {
      final pattern = RegExp(country.phonePattern!);
      if (!pattern.hasMatch(digitsOnly)) {
        return 'Format de numéro invalide pour ${country.name}';
      }
    }

    // Validations spécifiques par pays
    switch (country.codeIso.toUpperCase()) {
      case 'FR':
        // France: doit commencer par 0 ou être 9 chiffres
        if (!digitsOnly.startsWith('0') && digitsOnly.length != 9) {
          return 'Le numéro doit commencer par 0';
        }
        break;

      case 'SN':
        // Sénégal: doit commencer par 7
        if (!digitsOnly.startsWith('7')) {
          return 'Le numéro doit commencer par 7';
        }
        break;

      case 'CI':
        // Côte d'Ivoire: doit commencer par 0
        if (!digitsOnly.startsWith('0')) {
          return 'Le numéro doit commencer par 0';
        }
        break;

      case 'BJ':
        // Bénin: patterns mobiles commencent souvent par certains préfixes
        // Vous pouvez ajouter des validations spécifiques
        break;
    }

    return null;
  }

  /// Obtenir le numéro complet avec indicatif
  static String getFullNumber(String localNumber, CountryWithMethods country) {
    final digitsOnly = localNumber.replaceAll(RegExp(r'\D'), '');
    final phoneCode = country.phoneCode ?? '';

    // Si le numéro commence déjà par l'indicatif, ne pas le dupliquer
    if (digitsOnly.startsWith(phoneCode.replaceAll('+', ''))) {
      return '+$digitsOnly';
    }

    return '$phoneCode$digitsOnly';
  }

  /// Extraire uniquement les chiffres
  static String getDigitsOnly(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }

  /// Formater pour l'affichage (avec indicatif)
  static String formatForDisplay(String phone, CountryWithMethods country) {
    final digitsOnly = getDigitsOnly(phone);
    final phoneCode = country.phoneCode ?? '';

    // Formater le numéro local
    final formatter = PhoneInputFormatter(country);
    final formatted = formatter.formatPhoneNumber(digitsOnly, country.codeIso);

    return '$phoneCode $formatted';
  }
}

// ============================================
// PHONE FIELD HELPER
// ============================================

/// Helper pour créer un TextField de téléphone configuré
class PhoneFieldConfig {
  final CountryWithMethods country;

  PhoneFieldConfig(this.country);

  /// Obtenir l'input formatter
  PhoneInputFormatter get formatter => PhoneInputFormatter(country);

  /// Obtenir le hint text
  String get hintText {
    final format = country.phoneDisplayFormat;
    if (format != null) {
      return format;
    }

    // Fallback basé sur la longueur
    final length = country.phoneLength ?? 8;
    return 'X' * length;
  }

  /// Obtenir le prefix text (indicatif)
  String get prefixText {
    return country.phoneCode ?? '';
  }

  /// Obtenir le max length
  int get maxLength {
    final length = country.phoneLength ?? 15;
    // Ajouter de l'espace pour les espaces de formatage
    return length + (length ~/ 2);
  }

  /// Valider le numéro
  String? validate(String? value) {
    return PhoneValidator.validate(value, country);
  }
}
