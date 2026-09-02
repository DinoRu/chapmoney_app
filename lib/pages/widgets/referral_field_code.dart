import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/referral_models.dart';
import '../../../data/repositories/referral_repository.dart';
import '../../../service_locator.dart';

/// Champ de saisie du code parrainage pour l'écran d'inscription.
///
/// Vérifie le code en temps réel (debounced) et affiche le nom du parrain.
/// Le code vérifié est accessible via [onCodeValidated].
///
/// Usage dans SignUpScreen:
/// ```dart
/// ReferralCodeField(
///   onCodeValidated: (code) => setState(() => _referralCode = code),
/// )
/// ```
class ReferralCodeField extends StatefulWidget {
  /// Appelé quand le code est validé (null si effacé ou invalide)
  final ValueChanged<String?> onCodeValidated;

  const ReferralCodeField({super.key, required this.onCodeValidated});

  @override
  State<ReferralCodeField> createState() => _ReferralCodeFieldState();
}

class _ReferralCodeFieldState extends State<ReferralCodeField> {
  final _controller = TextEditingController();
  Timer? _debounce;

  bool _isChecking = false;
  ReferralCodeCheck? _result;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();

    final code = value.trim().toUpperCase();

    if (code.length < 6) {
      setState(() {
        _result = null;
        _isChecking = false;
      });
      widget.onCodeValidated(null);
      return;
    }

    setState(() => _isChecking = true);

    _debounce = Timer(const Duration(milliseconds: 600), () async {
      try {
        final repo = getIt<ReferralRepository>();
        final result = await repo.checkCode(code);
        if (mounted) {
          setState(() {
            _result = result;
            _isChecking = false;
          });
          widget.onCodeValidated(result.valid ? code : null);
        }
      } catch (_) {
        if (mounted) {
          setState(() {
            _result = const ReferralCodeCheck(
              valid: false,
              message: 'Erreur de vérification',
            );
            _isChecking = false;
          });
          widget.onCodeValidated(null);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Row(
          children: [
            Icon(Icons.card_giftcard, size: 16.w, color: Colors.grey[600]),
            SizedBox(width: 6.w),
            Text(
              'Code de parrainage (optionnel)',
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),

        // Input
        TextField(
          controller: _controller,
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(
            hintText: 'Ex: CHAPAB1234',
            hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: _result != null
                    ? (_result!.valid ? Colors.green : Colors.red)
                    : Colors.grey[300]!,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: _result != null
                    ? (_result!.valid
                          ? Colors.green.withValues(alpha: 0.5)
                          : Colors.red.withValues(alpha: 0.3))
                    : Colors.grey[300]!,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: _result != null
                    ? (_result!.valid ? Colors.green : Colors.red)
                    : AppColors.primary,
                width: 2,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            suffixIcon: _buildSuffix(),
          ),
          onChanged: _onChanged,
        ),

        // Résultat de vérification
        if (_result != null) ...[
          SizedBox(height: 6.h),
          Row(
            children: [
              Icon(
                _result!.valid ? Icons.check_circle : Icons.cancel,
                size: 14.w,
                color: _result!.valid ? Colors.green : Colors.red[400],
              ),
              SizedBox(width: 4.w),
              Text(
                _result!.valid
                    ? 'Parrainé par ${_result!.referrerName}'
                    : _result!.message,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: _result!.valid ? Colors.green : Colors.red[400],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget? _buildSuffix() {
    if (_isChecking) {
      return Padding(
        padding: EdgeInsets.all(12.w),
        child: SizedBox(
          width: 20.w,
          height: 20.h,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.primary,
          ),
        ),
      );
    }

    if (_result != null) {
      return Icon(
        _result!.valid ? Icons.check_circle : Icons.cancel,
        color: _result!.valid ? Colors.green : Colors.red[400],
      );
    }

    return null;
  }
}
