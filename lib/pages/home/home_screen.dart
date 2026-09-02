import 'dart:async';
import 'package:chapmoney/pages/referral/referral_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/events/transfer_event_bus.dart';
import '../../core/services/transaction_ws_services.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/finance_models.dart';
import '../../data/repositories/transaction_repository.dart';
import '../../service_locator.dart';
import '../blocs/conversion/conversion_bloc.dart';
import '../blocs/referral/referral_bloc.dart';
import '../transfer/transfer_details_page.dart';
import '../widgets/referral_home_card.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onProfileTap;
  final VoidCallback onHistoryTap;
  const HomeScreen({
    super.key,
    required this.onProfileTap,
    required this.onHistoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<ConversionBloc>()
                ..add(const ConversionEvent.loadCurrencies()),
        ),
        // ✅ PARRAINAGE: charger le code + stats
        BlocProvider(
          create: (context) =>
              getIt<ReferralBloc>()..add(const ReferralEvent.load()),
        ),
      ],
      child: HomeView(onProfileTap: onProfileTap, onHistoryTap: onHistoryTap),
    );
  }
}

class HomeView extends StatelessWidget {
  final VoidCallback onProfileTap;
  final VoidCallback onHistoryTap;
  const HomeView({
    super.key,
    required this.onProfileTap,
    required this.onHistoryTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
        title: Row(
          children: [
            Image.asset(
              'assets/images/chm_logo.png',
              height: 32.h,
              width: 32.w,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, size: 24.w),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.person_outline, size: 24.w),
            onPressed: onProfileTap,
          ),
        ],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Section de conversion
            Container(
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25.r),
                  bottomRight: Radius.circular(25.r),
                ),
              ),
              padding: EdgeInsets.all(5.w),
              child: const ConversionSection(),
            ),

            SizedBox(height: 16.h),

            // ═══════════════════════════════════════
            // ✅ PARRAINAGE — Carte d'invitation
            // ═══════════════════════════════════════
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ReferralHomeCard(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ReferralPage()),
                  );
                },
              ),
            ),

            SizedBox(height: 10.h),

            // ✅ Transactions récentes (depuis l'API)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: RecentTransactionsSection(onViewAllTap: onHistoryTap),
            ),

            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }
}

// ========== CONVERSION SECTION (inchangée) ==========

class ConversionSection extends StatefulWidget {
  const ConversionSection({super.key});

  @override
  State<ConversionSection> createState() => _ConversionSectionState();
}

class _ConversionSectionState extends State<ConversionSection> {
  final _sendAmountController = TextEditingController();
  final _receiveAmountController = TextEditingController();
  bool _isUpdatingSendField = false;
  bool _isUpdatingReceiveField = false;

  @override
  void dispose() {
    _sendAmountController.dispose();
    _receiveAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocConsumer<ConversionBloc, ConversionState>(
      listener: (context, state) {
        if (state.hasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Erreur de conversion'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }

        if (state is ConversionConverted) {
          if (state.mode == ConversionMode.send && !_isUpdatingReceiveField) {
            _isUpdatingReceiveField = true;
            _receiveAmountController.text = state.receiveAmount.toStringAsFixed(
              2,
            );
            _isUpdatingReceiveField = false;
          } else if (state.mode == ConversionMode.receive &&
              !_isUpdatingSendField) {
            _isUpdatingSendField = true;
            _sendAmountController.text = state.sendAmount.toStringAsFixed(2);
            _isUpdatingSendField = false;
          }
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Convertisseur de devises',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                'Vous envoyez',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8.h),

              // Send amount
              Container(
                decoration: BoxDecoration(
                  color: isDark ? Colors.transparent : Colors.grey[50],
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: isDark
                        ? AppColors.borderDark
                        : AppColors.borderLight,
                  ),
                  //   borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: TextField(
                        controller: _sendAmountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [],
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: InputDecoration(
                          hintText: '0.00',
                          hintStyle: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          fillColor: Colors.transparent,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 16.h,
                          ),
                          focusedBorder: InputBorder.none,
                        ),
                        onChanged: (value) {
                          if (!_isUpdatingSendField) {
                            final amount = double.tryParse(value) ?? 0;
                            context.read<ConversionBloc>().add(
                              ConversionEvent.updateSendAmount(amount: amount),
                            );
                          }
                        },
                      ),
                    ),
                    Container(
                      width: 1.5,
                      height: 50.h,
                      color: Colors.grey[300],
                    ),
                    Expanded(
                      flex: 2,
                      child: _buildCurrencyButton(
                        currency: state.fromCurrency,
                        onTap: () {
                          if (state.currencies != null) {
                            _showCurrencyPicker(
                              context: context,
                              currencies: state.currencies!,
                              currentCurrency: state.fromCurrency,
                              title: 'Devise source',
                              onSelect: (currency) {
                                context.read<ConversionBloc>().add(
                                  ConversionEvent.updateFromCurrency(
                                    currency: currency,
                                  ),
                                );
                              },
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),

              // Rate
              Center(
                child: Column(
                  children: [
                    if (state.currentRate != null) ...[
                      SizedBox(height: 8.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          '1 ${state.fromCurrency?.code} = ${state.currentRate!.toStringAsFixed(2)} ${state.toCurrency?.code}',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              SizedBox(height: 10.h),

              Text(
                'Ils reçoivent',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8.h),

              // Receive amount
              Container(
                decoration: BoxDecoration(
                  color: isDark ? Colors.transparent : Colors.grey[50],
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: isDark
                        ? AppColors.borderDark
                        : AppColors.borderLight,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: TextField(
                        controller: _receiveAmountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: state.hasResult ? Colors.green : null,
                        ),
                        decoration: InputDecoration(
                          hintText: '0.00',
                          hintStyle: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          fillColor: Colors.transparent,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 16.h,
                          ),
                        ),
                        onChanged: (value) {
                          if (!_isUpdatingReceiveField) {
                            final amount = double.tryParse(value) ?? 0;
                            context.read<ConversionBloc>().add(
                              ConversionEvent.updateReceiveAmount(
                                amount: amount,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    Container(
                      width: 1.5,
                      height: 50.h,
                      color: state.hasResult
                          ? Colors.green.withValues(alpha: 0.3)
                          : Colors.grey[300],
                    ),
                    Expanded(
                      flex: 2,
                      child: _buildCurrencyButton(
                        currency: state.toCurrency,
                        onTap: () {
                          if (state.currencies != null) {
                            _showCurrencyPicker(
                              context: context,
                              currencies: state.currencies!,
                              currentCurrency: state.toCurrency,
                              title: 'Devise cible',
                              onSelect: (currency) {
                                context.read<ConversionBloc>().add(
                                  ConversionEvent.updateToCurrency(
                                    currency: currency,
                                  ),
                                );
                              },
                            );
                          }
                        },
                      ),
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

  Widget _buildCurrencyButton({
    required Currency? currency,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (currency != null) ...[
              Text(
                currency.code,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),
            ] else
              Text(
                'Choisir',
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              ),
            SizedBox(width: 4.w),
            Icon(
              Icons.keyboard_arrow_down,
              size: 18.w,
              color: Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }

  void _showCurrencyPicker({
    required BuildContext context,
    required List<Currency> currencies,
    required Currency? currentCurrency,
    required String title,
    required Function(Currency) onSelect,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => CurrencyPickerSheet(
        currencies: currencies,
        currentCurrency: currentCurrency,
        title: title,
        onSelect: onSelect,
      ),
    );
  }
}

// ========== CURRENCY PICKER SHEET (inchangé) ==========

class CurrencyPickerSheet extends StatefulWidget {
  final List<Currency> currencies;
  final Currency? currentCurrency;
  final String title;
  final Function(Currency) onSelect;

  const CurrencyPickerSheet({
    super.key,
    required this.currencies,
    required this.currentCurrency,
    required this.title,
    required this.onSelect,
  });

  @override
  State<CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<CurrencyPickerSheet> {
  final _searchController = TextEditingController();
  List<Currency> _filteredCurrencies = [];

  @override
  void initState() {
    super.initState();
    _filteredCurrencies = widget.currencies;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterCurrencies(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredCurrencies = widget.currencies;
      } else {
        _filteredCurrencies = widget.currencies.where((currency) {
          final queryLower = query.toLowerCase();
          return currency.code.toLowerCase().contains(queryLower) ||
              currency.name.toLowerCase().contains(queryLower);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Brightness.dark == Theme.of(context).brightness;
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Rechercher une devise...',
                  prefixIcon: Icon(Icons.search, size: 24.w),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear, size: 20.w),
                          onPressed: () {
                            _searchController.clear();
                            _filterCurrencies('');
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  filled: true,
                  //   fillColor: Colors.grey[100],
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                ),
                onChanged: _filterCurrencies,
              ),
            ),
            SizedBox(height: 8.h),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: _filteredCurrencies.length,
                itemBuilder: (context, index) {
                  final currency = _filteredCurrencies[index];
                  final isSelected = currency.id == widget.currentCurrency?.id;

                  return ListTile(
                    leading: Container(
                      width: 55.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withValues(alpha: 0.1)
                            : isDark
                            ? AppColors.cardDark
                            : AppColors.cardLight,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Center(
                        child: Text(
                          currency.symbol,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      currency.code,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      currency.name,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(
                            Icons.check_circle,
                            color: AppColors.primary,
                            size: 24.w,
                          )
                        : null,
                    selected: isSelected,
                    selectedTileColor: AppColors.primary.withValues(
                      alpha: 0.05,
                    ),
                    onTap: () {
                      widget.onSelect(currency);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

// ============================================================
// ✅ RECENT TRANSACTIONS — REFAIT (API + temps réel)
// ============================================================

class RecentTransactionsSection extends StatefulWidget {
  final VoidCallback onViewAllTap;
  const RecentTransactionsSection({super.key, required this.onViewAllTap});

  @override
  State<RecentTransactionsSection> createState() =>
      _RecentTransactionsSectionState();
}

class _RecentTransactionsSectionState extends State<RecentTransactionsSection> {
  late Future<List<Transaction>> _transactionsFuture;
  StreamSubscription<void>? _eventBusSub;
  StreamSubscription? _wsSub;

  @override
  void initState() {
    super.initState();
    _loadTransactions();

    // ✅ Auto-refresh quand un transfert est créé localement
    _eventBusSub = TransferEventBus.instance.onTransferCompleted.listen((_) {
      _refresh();
    });

    // ✅ Auto-refresh quand l'admin change un status via WebSocket
    if (getIt.isRegistered<TransactionWsService>()) {
      _wsSub = getIt<TransactionWsService>().onStatusChanged.listen((_) {
        _refresh();
      });
    }
  }

  @override
  void dispose() {
    _eventBusSub?.cancel();
    _wsSub?.cancel();
    super.dispose();
  }

  void _loadTransactions() {
    _transactionsFuture = getIt<TransactionRepository>().getTransactions(
      page: 1,
      limit: 5,
    );
  }

  void _refresh() {
    if (mounted) {
      setState(() {
        _loadTransactions();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header: titre + "Voir tout"
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Transactions récentes',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: widget.onViewAllTap,
              child: Text(
                'Voir tout',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 4.h),

        // Contenu
        FutureBuilder<List<Transaction>>(
          future: _transactionsFuture,
          builder: (context, snapshot) {
            // Loading
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildShimmer();
            }

            // Error
            if (snapshot.hasError) {
              return _buildErrorState();
            }

            final transactions = snapshot.data ?? [];

            // Vide
            if (transactions.isEmpty) {
              return _buildEmptyState();
            }

            // ✅ Liste des transactions
            return Column(
              children: transactions
                  .map(
                    (tx) => _TransactionTile(
                      transaction: tx,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TransferDetailPage(transactionId: tx.id),
                          ),
                        );
                      },
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }

  // ============================================
  // SHIMMER LOADING
  // ============================================

  Widget _buildShimmer() {
    return Column(
      children: List.generate(
        3,
        (_) => Container(
          margin: EdgeInsets.only(bottom: 8.h),
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 120.w,
                      height: 12.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      width: 80.w,
                      height: 10.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 60.w,
                height: 14.h,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================
  // EMPTY STATE
  // ============================================

  Widget _buildEmptyState() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r)),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 48.w,
              color: Colors.grey[400],
            ),
            SizedBox(height: 12.h),
            Text(
              'Aucune transaction pour le moment',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // ERROR STATE
  // ============================================

  Widget _buildErrorState() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.red[300], size: 20.w),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              'Impossible de charger les transactions',
              style: TextStyle(fontSize: 13.sp, color: Colors.red[400]),
            ),
          ),
          TextButton(onPressed: _refresh, child: const Text('Réessayer')),
        ],
      ),
    );
  }
}

// ============================================================
// ✅ TRANSACTION TILE
// ============================================================

class _TransactionTile extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback onTap;

  const _TransactionTile({required this.transaction, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(transaction.status);

    return Card(
      margin: EdgeInsets.only(bottom: 8.h),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        // side: BorderSide(color: Colors.grey[200]!, width: 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Row(
            children: [
              // Avatar avec emoji status
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    transaction.status.emoji,
                    style: TextStyle(fontSize: 16.sp),
                  ),
                ),
              ),

              SizedBox(width: 12.w),

              // Nom + Date relative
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
                    SizedBox(height: 2.h),
                    Text(
                      _formatRelativeDate(transaction.timestamp),
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 8.w),

              // Montant + Badge status
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    transaction.formattedSenderAmount,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      //   color: Colors.grey[900],
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      transaction.status.displayName,
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(width: 4.w),

              // Chevron →
              Icon(Icons.chevron_right, size: 20.w, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.completed:
        return Colors.green;
      case TransactionStatus.fundsDeposited:
        return Colors.orange;
      case TransactionStatus.inProgress:
        return Colors.blue;
      case TransactionStatus.expired:
        return Colors.red;
      case TransactionStatus.cancelled:
        return Colors.grey;
    }
  }

  String _formatRelativeDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) {
      return 'À l\'instant';
    } else if (diff.inMinutes < 60) {
      return 'Il y a ${diff.inMinutes} min';
    } else if (diff.inHours < 24) {
      return 'Il y a ${diff.inHours}h';
    } else if (diff.inDays == 1) {
      return 'Hier ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } else if (diff.inDays < 7) {
      return 'Il y a ${diff.inDays}j';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
