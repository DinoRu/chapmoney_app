import 'package:chapmoney/pages/blocs/referral/referral_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/referral_models.dart';

/// Carte de parrainage pour la HomeScreen.
/// Affiche le code, le nombre de filleuls, et le bouton de partage.
class ReferralHomeCard extends StatelessWidget {
  final VoidCallback? onTap;

  const ReferralHomeCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReferralBloc, ReferralState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (myCode, stats, rewards) =>
              _buildCard(context, myCode, stats, rewards),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildCard(
    BuildContext context,
    MyReferralCode myCode,
    ReferralStats stats,
    List<ReferralReward> rewards,
  ) {
    final hasRewards = rewards.isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(Icons.card_giftcard, color: Colors.white, size: 20.w),
                SizedBox(width: 8.w),
                Text(
                  'Parrainage',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                if (hasRewards)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      '${rewards.length} bonus',
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 12.h),

            // Code + copier
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    myCode.referralCode,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                InkWell(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: myCode.referralCode));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Code copié !'),
                        duration: Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(Icons.copy, color: Colors.white, size: 18.w),
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Stats mini + bouton partager
            Row(
              children: [
                Expanded(
                  child: Text(
                    stats.totalReferrals > 0
                        ? '${stats.qualified} filleul${stats.qualified != 1 ? 's' : ''} actif${stats.qualified != 1 ? 's' : ''} · ${stats.totalReferrals} invité${stats.totalReferrals != 1 ? 's' : ''}'
                        : 'Invitez vos amis et gagnez des bonus !',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                ElevatedButton.icon(
                  onPressed: () {
                    Share.share(myCode.shareMessage);
                  },
                  icon: Icon(Icons.share, size: 16.w),
                  label: Text(
                    'Inviter',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
