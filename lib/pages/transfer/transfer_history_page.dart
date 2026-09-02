import 'package:chapmoney/pages/blocs/transfer_history/transfer_history_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/finance_models.dart';

import '../../service_locator.dart';
import 'transfer_details_page.dart';

class TransferHistoryPage extends StatelessWidget {
  const TransferHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<TransferHistoryBloc>()
            ..add(const TransferHistoryEvent.loadTransactions()),
      child: const _TransferHistoryView(),
    );
  }
}

class _TransferHistoryView extends StatelessWidget {
  const _TransferHistoryView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique des transferts'),
        centerTitle: true,
        actions: [
          // Bouton filtres
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterSheet(context),
          ),
        ],
      ),
      body: BlocBuilder<TransferHistoryBloc, TransferHistoryState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text('Initialisation...')),
            loading: () => _buildLoading(),
            loaded: (transactions, hasMore, status) =>
                _buildContent(context, transactions, hasMore, status),
            error: (message) => _buildError(context, message),
          );
        },
      ),
    );
  }

  // ============================================
  // LOADING STATE
  // ============================================

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16.h),
          Text(
            'Chargement...',
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  // ============================================
  // ERROR STATE
  // ============================================

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64.w, color: Colors.red),
            SizedBox(height: 16.h),
            Text(
              message,
              style: TextStyle(fontSize: 14.sp, color: Colors.red),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            ElevatedButton.icon(
              onPressed: () {
                context.read<TransferHistoryBloc>().add(
                  const TransferHistoryEvent.loadTransactions(),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // CONTENT
  // ============================================

  Widget _buildContent(
    BuildContext context,
    List<Transaction> transactions,
    bool hasMore,
    TransactionStatus? statusFilter,
  ) {
    if (transactions.isEmpty) {
      return _buildEmpty(context);
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<TransferHistoryBloc>().add(
          const TransferHistoryEvent.refresh(),
        );
      },
      child: Column(
        children: [
          // Badge de filtre actif
          if (statusFilter != null) _buildFilterBadge(context, statusFilter),

          // Liste des transactions
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: transactions.length + (hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == transactions.length) {
                  // Charger plus
                  return _buildLoadMoreButton(context);
                }

                final transaction = transactions[index];
                return _buildTransactionCard(context, transaction);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long, size: 80.w, color: Colors.grey[300]),
            SizedBox(height: 16.h),
            Text(
              'Aucun transfert',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Vos transferts apparaîtront ici',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[500]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // FILTER BADGE
  // ============================================

  Widget _buildFilterBadge(BuildContext context, TransactionStatus status) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: _getStatusColor(status.apiValue).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: _getStatusColor(status.apiValue)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.filter_list,
            size: 16.w,
            color: _getStatusColor(status.apiValue),
          ),
          SizedBox(width: 8.w),
          Text(
            'Filtre: ${_getStatusLabel(status.apiValue)}',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: _getStatusColor(status.apiValue),
            ),
          ),
          SizedBox(width: 8.w),
          InkWell(
            onTap: () {
              context.read<TransferHistoryBloc>().add(
                const TransferHistoryEvent.clearFilter(),
              );
            },
            child: Icon(
              Icons.close,
              size: 16.w,
              color: _getStatusColor(status.apiValue),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // TRANSACTION CARD
  // ============================================

  Widget _buildTransactionCard(BuildContext context, Transaction transaction) {
    return Card(
      margin: EdgeInsets.only(bottom: 10.h),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  TransferDetailPage(transactionId: transaction.id),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Row(
            children: [
              // Left: Nom + Date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.recipientName,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        // color: Colors.grey[900],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      _formatDateTime(transaction.timestamp),
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 12.w),

              // Right: Montant + Badge
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    transaction.formattedSenderAmount,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  _buildStatusDot(transaction.status),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================
  // STATUS DOT (simple)
  // ============================================

  Widget _buildStatusDot(TransactionStatus status) {
    final color = _getStatusColor(status.name);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(status.emoji, style: TextStyle(fontSize: 10.sp)),
    );
  }

  // ============================================
  // HELPERS
  // ============================================

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'effectuée':
      case 'completed':
        return Colors.green;
      case 'dépôt confirmé':
      case 'fundsdeposited':
        return Colors.orange;
      case 'expirée':
      case 'expired':
        return Colors.red;
      case 'annulée':
      case 'cancelled':
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  String _formatDateTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    // Si aujourd'hui, afficher l'heure
    if (diff.inDays == 0) {
      return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
    // Si hier
    else if (diff.inDays == 1) {
      return 'Hier ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
    // Si cette semaine (< 7 jours)
    else if (diff.inDays < 7) {
      return '${diff.inDays}j ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
    // Sinon date complète
    else {
      return '${date.day}/${date.month} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
  }

  Widget _buildStatusChip(TransactionStatus status) {
    final color = _getStatusColor(status.name);
    final label = status.displayName;
    final emoji = status.emoji;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: TextStyle(fontSize: 12.sp)),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // LOAD MORE BUTTON
  // ============================================

  Widget _buildLoadMoreButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            context.read<TransferHistoryBloc>().add(
              const TransferHistoryEvent.loadMore(),
            );
          },
          icon: const Icon(Icons.refresh),
          label: const Text('Charger plus'),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          ),
        ),
      ),
    );
  }

  // Suite de transfer_history_page.dart

  // ============================================
  // FILTER BOTTOM SHEET
  // ============================================

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            children: [
              // Handle
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 12.h, bottom: 8.h),
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),

              // Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Filtrer par statut',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(sheetContext),
                    ),
                  ],
                ),
              ),

              const Divider(),

              // Liste des filtres
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  children: [
                    _buildFilterOption(
                      context,
                      sheetContext,
                      null,
                      'Tous les transferts',
                      Icons.list,
                      Colors.blue,
                    ),
                    _buildFilterOption(
                      context,
                      sheetContext,
                      TransactionStatus.completed,
                      'Effectués',
                      Icons.check_circle,
                      Colors.green,
                    ),
                    _buildFilterOption(
                      context,
                      sheetContext,
                      TransactionStatus.fundsDeposited,
                      'Dépôt confirmé',
                      Icons.account_balance_wallet,
                      Colors.orange,
                    ),
                    _buildFilterOption(
                      context,
                      sheetContext,
                      TransactionStatus.expired,
                      'Expirés',
                      Icons.timer_off,
                      Colors.red,
                    ),
                    _buildFilterOption(
                      context,
                      sheetContext,
                      TransactionStatus.cancelled,
                      'Annulés',
                      Icons.cancel,
                      Colors.grey,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterOption(
    BuildContext context,
    BuildContext sheetContext,
    TransactionStatus? status,
    String label,
    IconData icon,
    Color color,
  ) {
    final currentStatus = context.read<TransferHistoryBloc>().state.maybeWhen(
      loaded: (_, _, statusFilter) => statusFilter,
      orElse: () => null,
    );

    final isSelected = status == currentStatus;

    return Card(
      margin: EdgeInsets.only(bottom: 8.h),
      elevation: isSelected ? 4 : 0,
      color: isSelected ? color.withValues(alpha: 0.1) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(
          color: isSelected ? color : Colors.grey[300]!,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, color: color, size: 20.w),
        ),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        trailing: isSelected
            ? Icon(Icons.check_circle, color: color, size: 24.w)
            : null,
        onTap: () {
          context.read<TransferHistoryBloc>().add(
            TransferHistoryEvent.filterByStatus(status: status),
          );
          Navigator.pop(sheetContext);
        },
      ),
    );
  }

  // ============================================
  // HELPERS
  // ============================================

  String _getStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'effectuée':
      case 'completed':
        return 'Effectués';
      case 'dépôt confirmé':
      case 'fundsdeposited':
        return 'Dépôt confirmé';
      case 'expirée':
      case 'expired':
        return 'Expirés';
      case 'annulée':
      case 'cancelled':
        return 'Annulés';
      default:
        return status;
    }
  }

  //   String _formatDate(DateTime date) {
  //     final now = DateTime.now();
  //     final diff = now.difference(date);

  //     if (diff.inDays == 0) {
  //       return 'Aujourd\'hui ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  //     } else if (diff.inDays == 1) {
  //       return 'Hier ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  //     } else if (diff.inDays < 7) {
  //       return '${diff.inDays} jours';
  //     } else {
  //       return '${date.day}/${date.month}/${date.year}';
  //     }
  //   }
}
