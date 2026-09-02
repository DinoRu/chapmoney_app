import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/referral_models.dart';
import '../../service_locator.dart';
import '../blocs/referral/referral_bloc.dart';

class ReferralPage extends StatelessWidget {
  const ReferralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ReferralBloc>()..add(const ReferralEvent.load()),
      child: const _ReferralPageContent(),
    );
  }
}

class _ReferralPageContent extends StatelessWidget {
  const _ReferralPageContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parrainage'),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocBuilder<ReferralBloc, ReferralState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (msg) => _buildError(context, msg),
            loaded: (myCode, stats, rewards) =>
                _buildContent(context, myCode, stats, rewards),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48.w, color: Colors.red[300]),
          SizedBox(height: 12.h),
          Text(
            message,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey),
          ),
          SizedBox(height: 16.h),
          TextButton(
            onPressed: () =>
                context.read<ReferralBloc>().add(const ReferralEvent.load()),
            child: const Text('Réessayer'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    MyReferralCode myCode,
    ReferralStats stats,
    List<ReferralReward> rewards,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ReferralBloc>().add(const ReferralEvent.refresh());
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Section partage ──
            _buildShareSection(context, myCode),
            SizedBox(height: 20.h),

            // ── Stats ──
            _buildStatsRow(stats),
            SizedBox(height: 20.h),

            // ── Rewards disponibles ──
            if (rewards.isNotEmpty) ...[
              _buildRewardsSection(rewards),
              SizedBox(height: 20.h),
            ],

            // ── Comment ça marche ──
            _buildHowItWorks(),
            SizedBox(height: 20.h),

            // ── Liste des filleuls ──
            if (stats.filleuls.isNotEmpty) ...[
              _buildFilleulsList(stats.filleuls),
              SizedBox(height: 20.h),
            ],
          ],
        ),
      ),
    );
  }

  // ─── PARTAGE ───

  Widget _buildShareSection(BuildContext context, MyReferralCode myCode) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Icon(Icons.card_giftcard, color: Colors.white, size: 40.w),
          SizedBox(height: 12.h),
          Text(
            'Votre code de parrainage',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          SizedBox(height: 8.h),

          // Code
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: myCode.referralCode));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Code copié !'),
                  behavior: SnackBarBehavior.floating,
                  duration: Duration(seconds: 1),
                ),
              );
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    myCode.referralCode,
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 3,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Icon(Icons.copy, color: Colors.white70, size: 20.w),
                ],
              ),
            ),
          ),

          SizedBox(height: 16.h),

          // Bouton partager
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => Share.share(myCode.shareMessage),
              icon: Icon(Icons.share, size: 18.w),
              label: Text(
                'Partager avec mes amis',
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── STATS ───

  Widget _buildStatsRow(ReferralStats stats) {
    return Row(
      children: [
        _buildStatCard(
          icon: Icons.people_outline,
          value: '${stats.totalReferrals}',
          label: 'Invités',
          color: Colors.blue,
        ),
        SizedBox(width: 10.w),
        _buildStatCard(
          icon: Icons.check_circle_outline,
          value: '${stats.qualified}',
          label: 'Actifs',
          color: Colors.green,
        ),
        SizedBox(width: 10.w),
        _buildStatCard(
          icon: Icons.hourglass_empty,
          value: '${stats.pending}',
          label: 'En attente',
          color: Colors.orange,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24.w),
            SizedBox(height: 6.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  // ─── REWARDS DISPONIBLES ───

  Widget _buildRewardsSection(List<ReferralReward> rewards) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Vos bonus disponibles',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        ...rewards.map(
          (r) => Container(
            margin: EdgeInsets.only(bottom: 8.h),
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(Icons.star, color: Colors.amber[700], size: 20.w),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '-${r.amount.toStringAsFixed(0)} ${r.currencyCode} sur les frais',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        r.rewardType == 'REFERRER'
                            ? 'Bonus parrain'
                            : 'Bonus de bienvenue',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                if (r.expiresAt != null)
                  Text(
                    _formatExpiry(r.expiresAt!),
                    style: TextStyle(fontSize: 11.sp, color: Colors.grey[500]),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatExpiry(String expiresAt) {
    try {
      final date = DateTime.parse(expiresAt);
      final diff = date.difference(DateTime.now());
      if (diff.inDays > 30) return '${(diff.inDays / 30).floor()} mois';
      if (diff.inDays > 0) return '${diff.inDays}j restants';
      return 'Expire bientôt';
    } catch (_) {
      return '';
    }
  }

  // ─── COMMENT ÇA MARCHE ───

  Widget _buildHowItWorks() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Comment ça marche ?',
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),
          _buildStep(
            number: '1',
            title: 'Partagez votre code',
            subtitle: 'Envoyez votre code à vos amis',
            icon: Icons.share,
            color: Colors.blue,
          ),
          SizedBox(height: 10.h),
          _buildStep(
            number: '2',
            title: 'Votre ami s\'inscrit',
            subtitle: 'Il reçoit un bonus immédiat',
            icon: Icons.person_add,
            color: Colors.green,
          ),
          SizedBox(height: 10.h),
          _buildStep(
            number: '3',
            title: 'Il fait son 1er transfert',
            subtitle: 'Vous recevez votre bonus !',
            icon: Icons.card_giftcard,
            color: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildStep({
    required String number,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 32.w,
          height: 32.h,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── LISTE FILLEULS ───

  Widget _buildFilleulsList(List<ReferralFilleul> filleuls) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mes filleuls',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        ...filleuls.map((f) {
          final isQualified = f.status == 'QUALIFIED' || f.status == 'REWARDED';
          return Container(
            margin: EdgeInsets.only(bottom: 8.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18.r,
                  backgroundColor: isQualified
                      ? Colors.green.withValues(alpha: 0.15)
                      : Colors.orange.withValues(alpha: 0.15),
                  child: Text(
                    f.refereeName.isNotEmpty ? f.refereeName[0] : '?',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isQualified ? Colors.green : Colors.orange,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        f.refereeName,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (f.createdAt != null)
                        Text(
                          _formatDate(f.createdAt!),
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.grey[500],
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: isQualified
                        ? Colors.green.withValues(alpha: 0.1)
                        : Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    isQualified ? 'Actif' : 'En attente',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: isQualified ? Colors.green : Colors.orange,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return '${date.day}/${date.month}/${date.year}';
    } catch (_) {
      return '';
    }
  }
}
