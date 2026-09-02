import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../data/models/referral_models.dart';

/// Bannière affichée dans la section frais de TransferPage
/// quand l'utilisateur a un bonus parrainage disponible.
///
/// Usage dans _buildFeesSection():
/// ```dart
/// if (availableReward != null)
///   ReferralDiscountBanner(
///     reward: availableReward,
///     originalFee: state.fees,
///     discountedFee: state.fees - availableReward.amount,
///   ),
/// ```
class ReferralDiscountBanner extends StatelessWidget {
  final ReferralReward reward;
  final double originalFee;
  final double discountedFee;

  const ReferralDiscountBanner({
    super.key,
    required this.reward,
    required this.originalFee,
    required this.discountedFee,
  });

  @override
  Widget build(BuildContext context) {
    final isFree = discountedFee <= 0;

    return Container(
      margin: EdgeInsets.only(top: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.amber.withValues(alpha: 0.1),
            Colors.orange.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.card_giftcard,
              color: Colors.amber[700],
              size: 20.w,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isFree ? 'Transfert GRATUIT !' : 'Bonus parrainage appliqué',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                    color: isFree ? Colors.green[700] : Colors.amber[800],
                  ),
                ),
                SizedBox(height: 2.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                    children: [
                      TextSpan(
                        text:
                            '${originalFee.toStringAsFixed(0)} ${reward.currencyCode}',
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.red,
                        ),
                      ),
                      TextSpan(
                        text: isFree
                            ? ' → 0 ${reward.currencyCode}'
                            : ' → ${discountedFee.toStringAsFixed(0)} ${reward.currencyCode}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              '-${reward.amount.toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
                color: Colors.green[700],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
