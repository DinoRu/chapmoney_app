import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/country_models.dart';
import '../../utility/phone_input_formatter.dart';

// ============================================
// PHONE TEXT FIELD
// ============================================

class PhoneTextField extends StatefulWidget {
  final CountryWithMethods country;
  final TextEditingController controller;
  final String? labelText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final bool enabled;

  const PhoneTextField({
    super.key,
    required this.country,
    required this.controller,
    this.labelText,
    this.errorText,
    this.onChanged,
    this.onEditingComplete,
    this.enabled = true,
  });

  @override
  State<PhoneTextField> createState() => _PhoneTextFieldState();
}

class _PhoneTextFieldState extends State<PhoneTextField> {
  late PhoneFieldConfig _config;

  @override
  void initState() {
    super.initState();
    _config = PhoneFieldConfig(widget.country);
  }

  @override
  void didUpdateWidget(PhoneTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Mettre à jour la config si le pays change
    if (oldWidget.country.id != widget.country.id) {
      _config = PhoneFieldConfig(widget.country);

      // Reformater le numéro existant avec le nouveau format
      if (widget.controller.text.isNotEmpty) {
        final digitsOnly = PhoneValidator.getDigitsOnly(widget.controller.text);
        final formatter = PhoneInputFormatter(widget.country);
        final formatted = formatter
            .formatEditUpdate(
              TextEditingValue.empty,
              TextEditingValue(text: digitsOnly),
            )
            .text;
        widget.controller.text = formatted;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label avec indicatif pays
        if (widget.labelText != null) ...[
          Row(
            children: [
              Text(
                widget.labelText!,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.country.flagEmoji,
                      style: TextStyle(fontSize: 12.sp),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      _config.prefixText,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.blue[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
        ],

        // TextField
        TextField(
          controller: widget.controller,
          enabled: widget.enabled,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            // FilteringTextInputFormatter.digitsOnly,
            _config.formatter,
          ],
          maxLength: _config.maxLength,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: _config.hintText,
            hintStyle: TextStyle(fontSize: 16.sp, color: Colors.grey[400]),
            errorText: widget.errorText,
            prefixIcon: Icon(Icons.phone, color: Colors.blue[700]),
            // Préfixe avec indicatif
            prefix: Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: Text(
                _config.prefixText,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ),
            // Counter supprimé (on utilise maxLength mais on cache le counter)
            counterText: '',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.blue, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            filled: true,
            fillColor: widget.enabled ? Colors.grey[50] : Colors.grey[100],
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
          ),
          onChanged: widget.onChanged,
          onEditingComplete: widget.onEditingComplete,
        ),

        // Indication du format
        if (widget.country.phoneDisplayFormat != null) ...[
          SizedBox(height: 4.h),
          Text(
            'Format: ${widget.country.phoneDisplayFormat}',
            style: TextStyle(
              fontSize: 11.sp,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }
}

// ============================================
// PHONE FIELD SIMPLE (Version simplifiée)
// ============================================

class SimplePhoneField extends StatelessWidget {
  final CountryWithMethods country;
  final TextEditingController controller;
  final String labelText;
  final ValueChanged<String> onChanged;

  const SimplePhoneField({
    super.key,
    required this.country,
    required this.controller,
    required this.labelText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final config = PhoneFieldConfig(country);

    return TextField(
      controller: controller,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        config.formatter,
      ],
      decoration: InputDecoration(
        labelText: labelText,
        hintText: config.hintText,
        prefixText: '${config.prefixText} ',
        prefixStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        prefixIcon: const Icon(Icons.phone),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        counterText: '',
      ),
      maxLength: config.maxLength,
      onChanged: onChanged,
    );
  }
}

// ============================================
// PHONE DISPLAY WIDGET (Pour affichage seulement)
// ============================================

class PhoneDisplay extends StatelessWidget {
  final String phoneNumber;
  final CountryWithMethods country;
  final TextStyle? style;

  const PhoneDisplay({
    super.key,
    required this.phoneNumber,
    required this.country,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final formatted = PhoneValidator.formatForDisplay(phoneNumber, country);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(country.flagEmoji, style: TextStyle(fontSize: 16.sp)),
        SizedBox(width: 6.w),
        Text(
          formatted,
          style:
              style ?? TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
