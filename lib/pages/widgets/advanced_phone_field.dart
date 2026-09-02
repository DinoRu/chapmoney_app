import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/country_models.dart';
import '../../utility/advanced_phone_formatter.dart';

// ============================================
// ADVANCED PHONE TEXT FIELD - VERSION AMÉLIORÉE
// ============================================

class AdvancedPhoneTextField extends StatefulWidget {
  final CountryWithMethods country;
  final TextEditingController controller;
  final String? labelText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final bool enabled;
  final bool showPrefix;
  final bool showFormatHint;
  final InputDecoration? decoration;

  const AdvancedPhoneTextField({
    super.key,
    required this.country,
    required this.controller,
    this.labelText,
    this.errorText,
    this.onChanged,
    this.onEditingComplete,
    this.enabled = true,
    this.showPrefix = true,
    this.showFormatHint = true,
    this.decoration,
  });

  @override
  State<AdvancedPhoneTextField> createState() => _AdvancedPhoneTextFieldState();
}

class _AdvancedPhoneTextFieldState extends State<AdvancedPhoneTextField> {
  late PhoneConfig _config;
  late TextEditingController _internalController;
  bool _isInternalUpdate = false;

  @override
  void initState() {
    super.initState();
    _config = PhoneConfig(widget.country);
    _internalController = widget.controller;

    // Formater le texte initial si présent
    if (_internalController.text.isNotEmpty) {
      _formatInitialText();
    }
  }

  @override
  void didUpdateWidget(AdvancedPhoneTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Mettre à jour la config si le pays change
    if (oldWidget.country.id != widget.country.id) {
      _config = PhoneConfig(widget.country);

      // Reformater le numéro avec le nouveau pays
      if (_internalController.text.isNotEmpty) {
        _reformatForNewCountry();
      }
    }
  }

  /// Formate le texte initial
  void _formatInitialText() {
    final digitsOnly = PhoneNumberValidator.getDigitsOnly(
      _internalController.text,
    );
    final formatted = _config.formatter.formatNumber(digitsOnly);

    _isInternalUpdate = true;
    _internalController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
    _isInternalUpdate = false;
  }

  /// Reformate pour un nouveau pays
  void _reformatForNewCountry() {
    final digitsOnly = PhoneNumberValidator.getDigitsOnly(
      _internalController.text,
    );

    // Limiter strictement au nombre de chiffres du nouveau pays
    final maxLength = _config.getExpectedLength();
    final limitedDigits = digitsOnly.length > maxLength
        ? digitsOnly.substring(0, maxLength)
        : digitsOnly;

    final formatted = _config.formatter.formatNumber(limitedDigits);

    _isInternalUpdate = true;
    _internalController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
    _isInternalUpdate = false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label avec drapeau et indicatif
        if (widget.labelText != null) ...[
          Row(
            children: [
              Text(
                widget.labelText!,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  //   color: Colors.grey[700],
                ),
              ),
              SizedBox(width: 8.w),
              if (widget.showPrefix) ...[
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: Colors.blue.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.country.flagEmoji,
                        style: TextStyle(fontSize: 14.sp),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        _config.prefix,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.blue[700],
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 10.h),
        ],

        // TextField
        TextField(
          controller: _internalController,
          enabled: widget.enabled,
          keyboardType: TextInputType.phone,
          inputFormatters: [_config.formatter],
          maxLength: _config.maxLength,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
          decoration:
              widget.decoration ??
              InputDecoration(
                hintText: _config.hintText,
                hintStyle: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey[400],
                  letterSpacing: 0.5,
                ),
                errorText: widget.errorText,
                prefixIcon: Icon(
                  Icons.phone_outlined,
                  color: Colors.blue[700],
                  size: 22.w,
                ),
                // Préfixe avec indicatif
                prefix: widget.showPrefix && _config.prefix.isNotEmpty
                    ? Padding(
                        padding: EdgeInsets.only(right: 8.w),
                        child: Text(
                          _config.prefix,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                      )
                    : null,
                // Masquer le compteur
                counterText: '',
                // Borders
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: Colors.red, width: 2),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: Colors.red, width: 2.5),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey[200]!, width: 1.5),
                ),
                // Remplissage
                filled: true,
                // fillColor: widget.enabled ? Colors.white : Colors.grey[50],
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 16.h,
                ),
              ),
          onChanged: (value) {
            if (!_isInternalUpdate && widget.onChanged != null) {
              widget.onChanged!(value);
            }
          },
          onEditingComplete: widget.onEditingComplete,
        ),

        // Indication du format attendu
        if (widget.showFormatHint &&
            widget.country.phoneDisplayFormat != null) ...[
          SizedBox(height: 6.h),
          Row(
            children: [
              Icon(Icons.info_outline, size: 12.sp, color: Colors.grey[500]),
              SizedBox(width: 4.w),
              Text(
                'Format: ${widget.country.phoneDisplayFormat}',
                style: TextStyle(
                  fontSize: 11.sp,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ],

        // Afficher le nombre de chiffres requis
        if (widget.showFormatHint) ...[
          SizedBox(height: 4.h),
          Row(
            children: [
              Icon(
                Icons.check_circle_outline,
                size: 12.sp,
                color: Colors.green[600],
              ),
              SizedBox(width: 4.w),
              Text(
                '${_config.getExpectedLength()} chiffres maximum',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  @override
  void dispose() {
    // Ne pas disposer le controller car il est géré par le parent
    super.dispose();
  }
}

// ============================================
// SIMPLE PHONE FIELD (Version compacte)
// ============================================

class SimplePhoneField extends StatelessWidget {
  final CountryWithMethods country;
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final bool showPrefix;

  const SimplePhoneField({
    super.key,
    required this.country,
    required this.controller,
    this.labelText,
    this.hintText,
    this.onChanged,
    this.showPrefix = true,
  });

  @override
  Widget build(BuildContext context) {
    final config = PhoneConfig(country);

    return TextField(
      controller: controller,
      keyboardType: TextInputType.phone,
      inputFormatters: [config.formatter],
      maxLength: config.maxLength,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText ?? config.hintText,
        prefixText: showPrefix ? '${config.prefix} ' : null,
        prefixStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        prefixIcon: const Icon(Icons.phone),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        counterText: '',
      ),
      onChanged: onChanged,
    );
  }
}

// ============================================
// PHONE DISPLAY WIDGET
// ============================================

class PhoneDisplay extends StatelessWidget {
  final String phoneNumber;
  final CountryWithMethods country;
  final TextStyle? style;
  final bool showFlag;
  final bool showCountryCode;

  const PhoneDisplay({
    super.key,
    required this.phoneNumber,
    required this.country,
    this.style,
    this.showFlag = true,
    this.showCountryCode = true,
  });

  @override
  Widget build(BuildContext context) {
    final formatted = PhoneNumberValidator.formatForDisplay(
      phoneNumber,
      country,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showFlag) ...[
          Text(country.flagEmoji, style: TextStyle(fontSize: 18.sp)),
          SizedBox(width: 8.w),
        ],
        Text(
          formatted,
          style:
              style ??
              TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.3,
              ),
        ),
      ],
    );
  }
}

// ============================================
// PHONE FORM FIELD (Avec validation intégrée)
// ============================================

class PhoneFormField extends StatelessWidget {
  final CountryWithMethods country;
  final TextEditingController controller;
  final String? labelText;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final AutovalidateMode? autovalidateMode;

  const PhoneFormField({
    super.key,
    required this.country,
    required this.controller,
    this.labelText,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.autovalidateMode,
  });

  @override
  Widget build(BuildContext context) {
    final config = PhoneConfig(country);

    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.phone,
      inputFormatters: [config.formatter],
      maxLength: config.maxLength,
      autovalidateMode: autovalidateMode,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
      decoration: InputDecoration(
        labelText: labelText,
        hintText: config.hintText,
        prefixIcon: Icon(Icons.phone_outlined, color: Colors.blue[700]),
        prefix: config.prefix.isNotEmpty
            ? Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Text(
                  config.prefix,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
              )
            : null,
        counterText: '',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        filled: true,
        fillColor: enabled ? Colors.white : Colors.grey[50],
      ),
      validator: validator ?? (value) => config.validate(value),
      onChanged: onChanged,
    );
  }
}
