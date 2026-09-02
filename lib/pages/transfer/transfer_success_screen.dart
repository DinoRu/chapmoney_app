import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/finance_models.dart';
import '../../service_locator.dart';
import '../blocs/transfer_confirmation/transfer_confirmation_bloc.dart';

class TransferSuccessPage extends StatelessWidget {
  final TransferPreviewResponse preview;

  const TransferSuccessPage({super.key, required this.preview});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TransferConfirmationBloc>()
        ..add(const TransferConfirmationEvent.startTimer(durationMinutes: 15)),
      child: _TransferSuccessView(preview: preview),
    );
  }
}

class _TransferSuccessView extends StatelessWidget {
  final TransferPreviewResponse preview;

  const _TransferSuccessView({required this.preview});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _showExitDialog(context);
        if (shouldPop == true && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text('Confirmer le dépôt'),
          centerTitle: true,
          automaticallyImplyLeading: false,
          elevation: 0,
        ),
        body: BlocConsumer<TransferConfirmationBloc, TransferConfirmationState>(
          listener: _onStateChanged,
          builder: (context, state) {
            return state.maybeWhen(
              waiting: (remaining) => _buildWaiting(context, remaining),
              submitting: () => _buildSubmitting(),
              confirmed: (transaction) => _buildConfirmed(context, transaction),
              expired: () => _buildExpired(context),
              cancelled: () => _buildCancelled(context),
              orElse: () => _buildWaiting(context, 900),
            );
          },
        ),
      ),
    );
  }

  void _onStateChanged(BuildContext context, TransferConfirmationState state) {
    state.maybeWhen(
      confirmed: (transaction) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Dépôt confirmé ! Réf: ${transaction.reference}'),
            backgroundColor: Colors.green,
          ),
        );
      },
      expired: () => _showExpiredDialog(context),
      error: (message, _) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: Colors.red),
        );
      },
      orElse: () {},
    );
  }

  // ============================================
  // WAITING
  // ============================================

  Widget _buildWaiting(BuildContext context, int remainingSeconds) {
    return Column(
      children: [
        _buildStickyTimer(remainingSeconds),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                SizedBox(height: 8.h),
                _buildPaymentCard(context),
                SizedBox(height: 24.h),
                _buildDepositConfirmButton(context),
                SizedBox(height: 16.h),
                _buildTransferSummary(),
                SizedBox(height: 12.h),
                _buildCancelButton(context),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ============================================
  // STICKY TIMER
  // ============================================

  Widget _buildStickyTimer(int remainingSeconds) {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    final isUrgent = remainingSeconds < 300;
    final isCritical = remainingSeconds < 60;
    final progress = remainingSeconds / 900;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isCritical
            ? Colors.red.shade600
            : isUrgent
            ? Colors.orange.shade600
            : Colors.blue.shade600,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Row(
              children: [
                Icon(
                  isCritical
                      ? Icons.warning_amber_rounded
                      : Icons.timer_outlined,
                  color: Colors.white,
                  size: 22.w,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    isCritical
                        ? 'Dernière minute !'
                        : isUrgent
                        ? 'Dépêchez-vous'
                        : 'Temps restant pour déposer',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 13.sp,
                      fontWeight: isUrgent
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
            ),
          ),
          LinearProgressIndicator(
            value: progress,
            minHeight: 3,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            valueColor: AlwaysStoppedAnimation<Color>(
              isCritical
                  ? Colors.red.shade200
                  : isUrgent
                  ? Colors.orange.shade200
                  : Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // CARTE PAIEMENT — Infos essentielles + bouton instructions
  // ============================================

  Widget _buildPaymentCard(BuildContext context) {
    final instructions = preview.paymentInstructions;
    final contactNumber =
        instructions.phoneNumber ?? instructions.accountNumber ?? 'N/A';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.payment,
                  color: Colors.orange[700],
                  size: 24.w,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  'Effectuez le dépôt',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          // Méthode + Montant
          _buildInfoRow('Méthode', preview.paymentMethod, Icons.credit_card),
          SizedBox(height: 16.h),
          _buildInfoRow(
            'Montant à déposer',
            preview.formattedTotalToPay,
            Icons.payments,
            valueColor: Colors.blue[700],
            isBold: true,
          ),

          SizedBox(height: 20.h),
          const Divider(),
          SizedBox(height: 16.h),

          // ✅ Numéro + Nom du compte — toujours visibles
          _buildCopyableField(
            context,
            label: 'Numéro',
            value: contactNumber,
            icon: Icons.credit_card,
          ),
          SizedBox(height: 10.h),
          _buildCopyableField(
            context,
            label: 'Nom du compte',
            value: instructions.ownerFullName,
            icon: Icons.person,
          ),

          SizedBox(height: 16.h),

          // ✅ Bouton "Instructions de paiement" → ouvre le BottomSheet
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showInstructionsSheet(context),
              icon: Icon(Icons.help_outline, size: 18.w),
              label: const Text('Instructions de paiement'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.blue[700],
                side: BorderSide(color: Colors.blue.shade200),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // BOTTOM SHEET — Instructions détaillées
  // ============================================

  void _showInstructionsSheet(BuildContext context) {
    final instructions = preview.paymentInstructions;
    final contactNumber =
        instructions.phoneNumber ?? instructions.accountNumber ?? 'N/A';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        padding: EdgeInsets.only(
          top: 12.h,
          left: 24.w,
          right: 24.w,
          bottom: MediaQuery.of(ctx).padding.bottom + 24.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),

            SizedBox(height: 20.h),

            // Titre
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    Icons.menu_book_rounded,
                    color: Colors.blue[700],
                    size: 22.w,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  'Instructions ${instructions.paymentType}',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Étapes
            _buildSheetStep(
              1,
              'Ouvrez votre application ${instructions.paymentType}',
              Icons.phone_android,
            ),
            _buildSheetStep(
              2,
              'Sélectionnez "Transfert d\'argent"',
              Icons.swap_horiz,
            ),
            _buildSheetStep(
              3,
              'Entrez le numéro: $contactNumber',
              Icons.dialpad,
            ),
            _buildSheetStep(
              4,
              'Entrez le montant: ${preview.formattedTotalToPay}',
              Icons.attach_money,
            ),
            _buildSheetStep(
              5,
              'Vérifiez que le nom affiché correspond à: ${instructions.ownerFullName}',
              Icons.verified_user,
            ),
            _buildSheetStep(
              6,
              'Confirmez le transfert avec votre code PIN',
              Icons.lock,
              isLast: true,
            ),

            SizedBox(height: 20.h),

            // Info
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.amber.shade300),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.amber[800],
                    size: 20.w,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      'Une fois le transfert effectué, revenez ici et '
                      'appuyez sur "Dépôt confirmé"',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.amber[900],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // Bouton fermer
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: const Text('J\'ai compris'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Étape dans le BottomSheet — avec icône et ligne de connexion
  Widget _buildSheetStep(
    int step,
    String text,
    IconData icon, {
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Colonne gauche: numéro + ligne
          SizedBox(
            width: 36.w,
            child: Column(
              children: [
                Container(
                  width: 28.w,
                  height: 28.h,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$step',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 2, color: Colors.blue.shade100),
                  ),
              ],
            ),
          ),

          SizedBox(width: 12.w),

          // Contenu
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 18.w, color: Colors.blue[400]),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(fontSize: 13.sp, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // RÉSUMÉ DU TRANSFERT
  // ============================================

  Widget _buildTransferSummary() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Résumé du transfert',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.h),
          const Divider(),
          SizedBox(height: 16.h),
          _buildSummaryRow('Destinataire', preview.recipientName),
          SizedBox(height: 12.h),
          _buildSummaryRow('Téléphone', preview.recipientPhone),
          SizedBox(height: 12.h),
          _buildSummaryRow('Montant envoyé', preview.formattedSenderAmount),
          SizedBox(height: 12.h),
          _buildSummaryRow(
            'Montant reçu',
            preview.formattedReceiverAmount,
            valueColor: Colors.green[700],
          ),
          SizedBox(height: 12.h),
          _buildSummaryRow('Réception via', preview.receivingMethod),
        ],
      ),
    );
  }

  // ============================================
  // BOUTONS
  // ============================================

  Widget _buildDepositConfirmButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: ElevatedButton(
        onPressed: () => _showDepositConfirmDialog(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, size: 22.w),
            SizedBox(width: 10.w),
            Text(
              'Dépôt confirmé',
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCancelButton(BuildContext context) {
    return TextButton(
      onPressed: () => _showCancelDialog(context),
      child: Text(
        'Annuler le transfert',
        style: TextStyle(color: Colors.red, fontSize: 14.sp),
      ),
    );
  }

  // ============================================
  // ÉTATS FINAUX
  // ============================================

  Widget _buildSubmitting() {
    return Center(
      child: Card(
        margin: EdgeInsets.all(32.w),
        child: Padding(
          padding: EdgeInsets.all(32.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              SizedBox(height: 20.h),
              Text(
                'Enregistrement du dépôt...',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8.h),
              Text(
                'Veuillez patienter',
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConfirmed(BuildContext context, Transaction transaction) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_circle, size: 60.w, color: Colors.green),
            ),
            SizedBox(height: 24.h),
            Text(
              'Dépôt confirmé !',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),
            Text(
              'Référence: ${transaction.reference}',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.blue[700],
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Votre transfert est en attente de vérification par notre équipe.',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpired(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.timer_off, size: 60.w, color: Colors.red),
            ),
            SizedBox(height: 24.h),
            Text(
              'Temps écoulé',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Le délai de 15 minutes est écoulé.\n'
              'Aucune transaction n\'a été enregistrée.',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Retour à l\'accueil'),
            ),
            SizedBox(height: 12.h),
            TextButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Faire un nouveau transfert'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCancelled(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cancel, size: 60.w, color: Colors.grey),
            SizedBox(height: 24.h),
            Text(
              'Transfert annulé',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),
            Text(
              'Aucune transaction n\'a été enregistrée.',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
            ),
            SizedBox(height: 32.h),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // HELPERS
  // ============================================

  Widget _buildInfoRow(
    String label,
    String value,
    IconData icon, {
    Color? valueColor,
    bool isBold = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20.w, color: Colors.blue),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 4.h),
              Text(
                value,
                style: TextStyle(
                  fontSize: isBold ? 16.sp : 14.sp,
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                  color: valueColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  Widget _buildCopyableField(
    BuildContext context, {
    required String label,
    required String value,
    IconData? icon,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18.w, color: Colors.blue[400]),
            SizedBox(width: 10.w),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.copy, size: 20),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: value));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$label copié'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ============================================
  // DIALOGS
  // ============================================

  Future<void> _showDepositConfirmDialog(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmer le dépôt'),
        content: Text(
          'Confirmez-vous avoir déposé ${preview.formattedTotalToPay} ?\n\n'
          'Votre transfert sera enregistré et vérifié par notre équipe.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Non, pas encore'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Oui, j\'ai déposé'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<TransferConfirmationBloc>().add(
        TransferConfirmationEvent.confirmDeposit(preview: preview),
      );
    }
  }

  Future<void> _showCancelDialog(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Annuler le transfert'),
        content: const Text(
          'Êtes-vous sûr de vouloir annuler ?\n\n'
          'Aucune transaction ne sera enregistrée.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Non'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Oui, annuler'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<TransferConfirmationBloc>().add(
        const TransferConfirmationEvent.cancel(),
      );
    }
  }

  Future<bool?> _showExitDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Quitter cette page ?'),
        content: const Text(
          'Le timer continue en arrière-plan.\n\n'
          'Vous devez confirmer le dépôt avant expiration.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Rester'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Quitter'),
          ),
        ],
      ),
    );
  }

  void _showExpiredDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.timer_off, color: Colors.red),
            SizedBox(width: 12.w),
            const Text('Temps écoulé'),
          ],
        ),
        content: const Text(
          'Le délai de 15 minutes est écoulé.\n'
          'Aucune transaction n\'a été enregistrée.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
