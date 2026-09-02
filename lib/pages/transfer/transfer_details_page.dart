import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/finance_models.dart';
import '../../service_locator.dart';
import '../blocs/transfer_detail/transfer_detail_bloc.dart';

class TransferDetailPage extends StatelessWidget {
  final String transactionId;

  const TransferDetailPage({super.key, required this.transactionId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TransferDetailBloc>()
        ..add(
          TransferDetailEvent.loadTransaction(transactionId: transactionId),
        ),
      child: const _TransferDetailView(),
    );
  }
}

class _TransferDetailView extends StatelessWidget {
  const _TransferDetailView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails du transfert'),
        centerTitle: true,
      ),
      body: BlocConsumer<TransferDetailBloc, TransferDetailState>(
        listener: (context, state) {
          state.maybeWhen(
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message), backgroundColor: Colors.red),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text('Initialisation...')),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (transaction) => _buildContent(context, transaction),
            error: (message) => _buildError(context, message),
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
          Icon(Icons.error_outline, size: 48.w, color: Colors.red),
          SizedBox(height: 16.h),
          Text(message, style: TextStyle(color: Colors.red)),
          SizedBox(height: 16.h),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Retour'),
          ),
        ],
      ),
    );
  }

  // ============================================
  // CONTENT ULTRA SIMPLE
  // ============================================

  Widget _buildContent(BuildContext context, Transaction transaction) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(top: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Statut avec badge
          _buildStatusBadge(transaction.status),

          SizedBox(height: 24.h),

          // Toutes les infos dans une seule card
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  // Montant envoyé
                  _buildInfoRow(
                    context,
                    'Montant envoyé',
                    transaction.formattedSenderAmount,
                    color: Colors.blue[700],
                  ),

                  SizedBox(height: 12.h),
                  Divider(height: 1),
                  SizedBox(height: 12.h),

                  // Montant reçu
                  _buildInfoRow(
                    context,
                    'Montant reçu',
                    transaction.formattedReceiverAmount,
                    color: Colors.green[700],
                  ),

                  SizedBox(height: 12.h),
                  Divider(height: 1),
                  SizedBox(height: 12.h),

                  // Destinataire
                  _buildInfoRow(
                    context,
                    'Destinataire',
                    transaction.recipientName,
                  ),

                  SizedBox(height: 12.h),
                  Divider(height: 1),
                  SizedBox(height: 12.h),

                  // Téléphone
                  _buildInfoRow(
                    context,
                    'Téléphone',
                    transaction.recipientPhone,
                  ),

                  SizedBox(height: 12.h),
                  Divider(height: 1),
                  SizedBox(height: 12.h),

                  // Date et heure
                  _buildInfoRow(
                    context,
                    'Date et heure',
                    _formatDateTime(transaction.timestamp),
                  ),

                  SizedBox(height: 12.h),
                  Divider(height: 1),
                  SizedBox(height: 12.h),

                  // ID Transaction (avec copie)
                  _buildInfoRow(
                    context,
                    'ID Transaction',
                    transaction.reference,
                    trailing: IconButton(
                      icon: Icon(
                        Icons.copy,
                        size: 18.w,
                        color: Colors.grey[600],
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(text: transaction.reference),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Référence copiée'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 12.h),
                  Divider(height: 1),
                  SizedBox(height: 12.h),

                  // Taux de change
                  _buildInfoRow(
                    context,
                    'Taux de change',
                    '1 ${transaction.senderCurrency} = ${transaction.conversionRate.toStringAsFixed(2)} ${transaction.receiverCurrency}',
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
  // STATUS BADGE
  // ============================================

  Widget _buildStatusBadge(TransactionStatus status) {
    final color = _getStatusColor(status);

    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(status.emoji, style: TextStyle(fontSize: 16.sp)),
            SizedBox(width: 8.w),
            Text(
              status.displayName,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // INFO ROW
  // ============================================

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value, {
    Color? color,
    Widget? trailing,
  }) {
    bool isDark = Brightness.dark == Theme.of(context).brightness;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: color ?? (isDark ? Colors.white : Colors.black),
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              if (trailing != null) ...[SizedBox(width: 5.w), trailing],
            ],
          ),
        ),
      ],
    );
  }

  // ============================================
  // HELPERS
  // ============================================

  Color _getStatusColor(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.completed:
        return Colors.green;
      case TransactionStatus.fundsDeposited:
      case TransactionStatus.inProgress:
        return Colors.blue;
      case TransactionStatus.expired:
        return Colors.red;
      case TransactionStatus.cancelled:
        return Colors.grey;
    }
  }

  String _formatDateTime(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} à ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
