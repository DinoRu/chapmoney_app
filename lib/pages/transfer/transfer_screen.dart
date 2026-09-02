import 'package:chapmoney/core/theme/app_theme.dart';
import 'package:chapmoney/pages/widgets/advanced_phone_field.dart';
import 'package:chapmoney/pages/widgets/referral_discount_banner.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/country_models.dart';

import '../../data/models/referral_models.dart';
import '../../data/models/transfer_preview_data.dart';
import '../../data/repositories/referral_repository.dart';
import '../../service_locator.dart';
import '../blocs/transfer/transfer_bloc.dart';
import 'transfer_preview_screen.dart';

class TransferPage extends StatefulWidget {
  const TransferPage({super.key});

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  final _sendAmountController = TextEditingController();
  final _receiveAmountController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();

  final _sendAmountFocusNode = FocusNode();
  final _receiveAmountFocusNode = FocusNode();

  bool _isSendAmountEditing = false;
  bool _isReceiveAmountEditing = false;

  ReferralReward? _availableReward;

  @override
  void initState() {
    super.initState();
    context.read<TransferBloc>().add(const TransferEvent.initialize());
    _sendAmountFocusNode.addListener(() {
      setState(() {
        _isSendAmountEditing = _sendAmountFocusNode.hasFocus;
      });
    });

    _receiveAmountFocusNode.addListener(() {
      setState(() {
        _isReceiveAmountEditing = _receiveAmountFocusNode.hasFocus;
      });
    });

    // ✅ PARRAINAGE: charger le bonus disponible
    _loadReferralReward();
  }

  Future<void> _loadReferralReward() async {
    try {
      final rewards = await getIt<ReferralRepository>().getMyRewards();
      if (rewards.isNotEmpty && mounted) {
        setState(() => _availableReward = rewards.first);
      }
    } catch (_) {
      // Silencieux — pas de reward dispo, pas grave
    }
  }

  @override
  void dispose() {
    _sendAmountController.dispose();
    _receiveAmountController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _sendAmountFocusNode.dispose();
    _receiveAmountFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouveau transfert'), elevation: 0),
      body: BlocConsumer<TransferBloc, TransferState>(
        listener: (context, state) {
          // ============================================
          // ✅ FIX: Navigation avec gestion du retour
          // ============================================
          if (state is Validated) {
            Navigator.push<bool>(
              context,
              MaterialPageRoute(
                builder: (context) => TransferPreviewPage(
                  data: TransferPreviewData(
                    fromCountryId: state.sendCountry.id,
                    toCountryId: state.receiveCountry.id,
                    fromCountryName: state.sendCountry.name,
                    toCountryName: state.receiveCountry.name,
                    fromCountryIso: state.sendCountry.codeIso,
                    toCountryIso: state.receiveCountry.codeIso,
                    amount: state.sendAmount,
                    includeFee: state.includeFees,
                    paymentTypeId: state.selectedPaymentMethod.id,
                    paymentTypeName: state.selectedPaymentMethod.type,
                    receivingTypeId: state.selectedReceivingMethod.id,
                    receivingTypeName: state.selectedReceivingMethod.type,
                    recipientName: state.recipientFirstName,
                    recipientPhone: state.recipientPhone,
                  ),
                ),
              ),
            ).then((transferCompleted) {
              if (!context.mounted) return;

              if (transferCompleted == true) {
                // ✅ Transfert complété → tout réinitialiser
                context.read<TransferBloc>().add(
                  const TransferEvent.initialize(),
                );
                _sendAmountController.clear();
                _receiveAmountController.clear();
                _lastNameController.clear();
                _phoneController.clear();
              } else {
                // ✅ Retour arrière → restaurer l'état Ready intact
                context.read<TransferBloc>().add(
                  const TransferEvent.restoreReady(),
                );
              }
            });
          }

          if (state is Ready && state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
          }

          // Synchroniser les controllers avec l'état
          if (state is Ready) {
            if (!_isSendAmountEditing) {
              final newText = state.sendAmount > 0
                  ? state.sendAmount.toStringAsFixed(0)
                  : '';
              if (_sendAmountController.text != newText) {
                _sendAmountController.text = newText;
              }
            }

            if (!_isReceiveAmountEditing) {
              final newText = state.receiveAmount > 0
                  ? state.receiveAmount.toStringAsFixed(0)
                  : '';
              if (_receiveAmountController.text != newText) {
                _receiveAmountController.text = newText;
              }
            }
          }
        },
        builder: (context, state) {
          if (state is Validated) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is Loading || state is Initial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is Error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<TransferBloc>().add(
                        const TransferEvent.initialize(),
                      );
                    },
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          if (state is! Ready) {
            return const SizedBox.shrink();
          }

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildConversionSection(state),
                SizedBox(height: 8.h),
                _buildFeesSection(state),
                SizedBox(height: 8.h),
                _buildPaymentMethodSection(state),
                SizedBox(height: 24.h),
                _buildRecipientSection(state),
                SizedBox(height: 32.h),
                _buildContinueButton(state),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildConversionSection(Ready state) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.w, horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAmountRow(
            label: 'Vous envoyez',
            controller: _sendAmountController,
            focusNode: _sendAmountFocusNode,
            amount: state.sendAmount,
            country: state.sendCountry,
            countries: state.countries,
            onAmountChanged: (value) {
              final amount = double.tryParse(value) ?? 0;
              context.read<TransferBloc>().add(
                TransferEvent.updateSendAmount(amount),
              );
            },
            onCountryChanged: (country) {
              context.read<TransferBloc>().add(
                TransferEvent.updateSendCountry(country),
              );
            },
            canSendOnly: true,
            isActive: _isSendAmountEditing,
          ),

          SizedBox(height: 10.h),

          if (state.exchangeRate > 0)
            Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.trending_up, size: 16.w, color: Colors.blue),
                    SizedBox(width: 4.w),
                    Text(
                      '1 ${state.sendCountry.currency?.code ?? ''} = ${state.exchangeRate.toStringAsFixed(2)} ${state.receiveCountry.currency?.code ?? ''}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.blue[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          SizedBox(height: 10.h),

          _buildAmountRow(
            label: 'Le bénéficiaire reçoit',
            controller: _receiveAmountController,
            focusNode: _receiveAmountFocusNode,
            amount: state.receiveAmount,
            country: state.receiveCountry,
            countries: state.countries,
            onAmountChanged: (value) {
              final amount = double.tryParse(value) ?? 0;
              context.read<TransferBloc>().add(
                TransferEvent.updateReceiveAmount(amount),
              );
            },
            onCountryChanged: (country) {
              context.read<TransferBloc>().add(
                TransferEvent.updateReceiveCountry(country),
              );
            },
            isResult: state.receiveAmount > 0 && !_isReceiveAmountEditing,
            isActive: _isReceiveAmountEditing,
          ),
        ],
      ),
    );
  }

  Widget _buildAmountRow({
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    required double amount,
    required CountryWithMethods country,
    required List<CountryWithMethods> countries,
    required Function(String) onAmountChanged,
    required Function(CountryWithMethods) onCountryChanged,
    bool canSendOnly = false,
    bool isResult = false,
    bool isActive = false,
  }) {
    final availableCountries = canSendOnly
        ? countries.where((c) => c.canSend).toList()
        : countries;

    bool isDark = Brightness.dark == Theme.of(context).brightness;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: false,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d+\.?\d{0,2}'),
                    ),
                  ],
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: isResult ? Colors.green[700] : null,
                  ),
                  decoration: InputDecoration(
                    hintText: '0.00',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    fillColor: Colors.transparent,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                  ),
                  onChanged: onAmountChanged,
                ),
              ),
              Container(width: 1, height: 40.h, color: Colors.grey[300]),
              InkWell(
                onTap: () => _showCountryPicker(
                  context,
                  availableCountries,
                  country,
                  onCountryChanged,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CountryFlag.fromCountryCode(
                        country.codeIso,
                        theme: ImageTheme(
                          shape: Circle(),
                          width: 32,
                          height: 32,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${country.currency?.code ?? ''} ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18.sp,
                        ),
                      ),

                      Icon(Icons.keyboard_arrow_down_rounded, size: 24.w),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeesSection(Ready state) {
    final currencySymbol = state.sendCountry.currency?.symbol ?? '';

    // Calculer la réduction si un bonus est disponible
    final hasDiscount = _availableReward != null && state.fees > 0;
    final discountedFee = hasDiscount
        ? (state.fees - _availableReward!.amount).clamp(0.0, double.infinity)
        : state.fees;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row existante: "Inclure les frais" + Switch
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Inclure les frais',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (state.fees > 0)
                    Text(
                      hasDiscount
                          ? 'Frais: $currencySymbol${discountedFee.toStringAsFixed(2)} (au lieu de ${state.fees.toStringAsFixed(2)})'
                          : 'Frais: $currencySymbol${state.fees.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: hasDiscount
                            ? Colors.green[700]
                            : Colors.grey[600],
                        fontWeight: hasDiscount
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                ],
              ),
              Switch(
                value: state.includeFees,
                onChanged: (_) {
                  context.read<TransferBloc>().add(
                    const TransferEvent.toggleIncludeFees(),
                  );
                },
              ),
            ],
          ),

          // ✅ PARRAINAGE: Bannière de réduction
          if (hasDiscount)
            ReferralDiscountBanner(
              reward: _availableReward!,
              originalFee: state.fees,
              discountedFee: discountedFee,
            ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodSection(Ready state) {
    final paymentMethods = state.sendCountry.paymentTypes;

    if (paymentMethods.isEmpty) {
      return const SizedBox.shrink();
    }

    if (state.selectedPaymentMethod == null && paymentMethods.isNotEmpty) {
      Future.microtask(() {
        context.read<TransferBloc>().add(
          TransferEvent.selectPaymentMethod(paymentMethods.first),
        );
      });
    }

    final selected = state.selectedPaymentMethod ?? paymentMethods.first;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Méthode de paiement',
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),
          InkWell(
            onTap: () => _showPaymentMethodPicker(
              context,
              paymentMethods,
              selected,
              (method) {
                context.read<TransferBloc>().add(
                  TransferEvent.selectPaymentMethod(method),
                );
              },
            ),
            child: Container(
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                border: Border.all(color: Colors.orange, width: 2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      _getPaymentIcon(selected.type),
                      color: Colors.orange[700],
                      size: 24.w,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selected.type,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    color: Colors.orange[700],
                    size: 28.w,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipientSection(Ready state) {
    final receivingMethods = state.receiveCountry.receivingTypes;

    if (receivingMethods.isEmpty) {
      return const SizedBox.shrink();
    }

    if (state.selectedReceivingMethod == null && receivingMethods.isNotEmpty) {
      Future.microtask(() {
        context.read<TransferBloc>().add(
          TransferEvent.selectReceivingMethod(receivingMethods.first),
        );
      });
    }

    final selectedReceiving =
        state.selectedReceivingMethod ?? receivingMethods.first;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Informations du destinataire',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _lastNameController,
            decoration: InputDecoration(
              labelText: 'Nom & Prénom',
              hintText: 'Ex: Diallo',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              prefixIcon: const Icon(Icons.person_outline),
            ),
            onChanged: (value) {
              context.read<TransferBloc>().add(
                TransferEvent.updateRecipientFirstName(value),
              );
            },
          ),
          SizedBox(height: 12.h),
          AdvancedPhoneTextField(
            country: state.receiveCountry,
            controller: _phoneController,
            labelText: 'Numéro de téléphone',
            showPrefix: true,
            showFormatHint: true,
            onChanged: (value) {
              context.read<TransferBloc>().add(
                TransferEvent.updateRecipientPhone(value),
              );
            },
          ),
          SizedBox(height: 16.h),
          Text(
            'Méthode de réception',
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8.h),
          InkWell(
            onTap: () => _showReceivingMethodPicker(
              context,
              receivingMethods,
              selectedReceiving,
              (method) {
                context.read<TransferBloc>().add(
                  TransferEvent.selectReceivingMethod(method),
                );
              },
            ),
            child: Container(
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      _getReceivingIcon(selectedReceiving.type),
                      color: Colors.green[700],
                      size: 24.w,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      selectedReceiving.type,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    color: Colors.green[700],
                    size: 28.w,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton(Ready state) {
    final isValid =
        state.sendAmount > 0 &&
        state.selectedPaymentMethod != null &&
        state.selectedReceivingMethod != null &&
        state.recipientFirstName.trim().isNotEmpty &&
        state.recipientPhone.trim().isNotEmpty;

    return ElevatedButton(
      onPressed: isValid
          ? () {
              context.read<TransferBloc>().add(
                const TransferEvent.validateAndContinue(),
              );
            }
          : null,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        // disabledBackgroundColor: Colors.grey[300],
      ),
      child: Text(
        'Continuer',
        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ============================================
  // BOTTOM SHEETS
  // ============================================

  void _showCountryPicker(
    BuildContext context,
    List<CountryWithMethods> countries,
    CountryWithMethods selectedCountry,
    Function(CountryWithMethods) onSelected,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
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
                        'Sélectionner un pays',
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
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: countries.length,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemBuilder: (context, index) {
                    final country = countries[index];
                    final isSelected = country.id == selectedCountry.id;

                    return ListTile(
                      leading: Container(
                        width: 48.w,
                        height: 48.h,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.blue.withValues(alpha: 0.15)
                              : Colors.grey[100],
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: CountryFlag.fromCountryCode(
                            country.codeIso,
                            theme: ImageTheme(
                              shape: Circle(),
                              width: 32,
                              height: 32,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        country.name,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        country.currency?.code ?? '',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(Icons.check_circle, color: Colors.blue)
                          : null,
                      selected: isSelected,
                      selectedTileColor: Colors.blue.withValues(alpha: 0.05),
                      onTap: () {
                        onSelected(country);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showPaymentMethodPicker(
    BuildContext context,
    List<PaymentType> methods,
    PaymentType selected,
    Function(PaymentType) onSelected,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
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
                        'Méthode de paiement',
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
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: methods.length,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemBuilder: (context, index) {
                    final method = methods[index];
                    final isSelected = method.id == selected.id;

                    return Card(
                      margin: EdgeInsets.only(bottom: 8.h),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(
                          color: isSelected ? Colors.orange : Colors.grey[300]!,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      color: isSelected
                          ? Colors.orange.withValues(alpha: 0.05)
                          : null,
                      child: ListTile(
                        leading: Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            _getPaymentIcon(method.type),
                            color: Colors.orange[700],
                            size: 22.w,
                          ),
                        ),
                        title: Text(
                          method.type,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              method.ownerFullName,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey[700],
                              ),
                            ),
                            if (method.phoneNumber != null)
                              Text(
                                method.phoneNumber!,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.grey[600],
                                ),
                              ),
                          ],
                        ),
                        trailing: isSelected
                            ? Icon(
                                Icons.check_circle,
                                color: Colors.orange,
                                size: 24.w,
                              )
                            : null,
                        onTap: () {
                          onSelected(method);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showReceivingMethodPicker(
    BuildContext context,
    List<ReceivingType> methods,
    ReceivingType selected,
    Function(ReceivingType) onSelected,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.5,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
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
                        'Méthode de réception',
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
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: methods.length,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemBuilder: (context, index) {
                    final method = methods[index];
                    final isSelected = method.id == selected.id;

                    return Card(
                      margin: EdgeInsets.only(bottom: 8.h),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(
                          color: isSelected ? Colors.green : Colors.grey[300]!,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      color: isSelected
                          ? Colors.green.withValues(alpha: 0.05)
                          : null,
                      child: ListTile(
                        leading: Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            _getReceivingIcon(method.type),
                            color: Colors.green[700],
                            size: 22.w,
                          ),
                        ),
                        title: Text(
                          method.type,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          'Méthode de réception',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey[600],
                          ),
                        ),
                        trailing: isSelected
                            ? Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 24.w,
                              )
                            : null,
                        onTap: () {
                          onSelected(method);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================
  // HELPERS
  // ============================================

  IconData _getPaymentIcon(String type) {
    final typeLower = type.toLowerCase();
    if (typeLower.contains('card') || typeLower.contains('carte')) {
      return Icons.credit_card;
    } else if (typeLower.contains('bank') || typeLower.contains('banque')) {
      return Icons.account_balance;
    } else if (typeLower.contains('mobile') || typeLower.contains('money')) {
      return Icons.phone_android;
    } else {
      return Icons.payment;
    }
  }

  IconData _getReceivingIcon(String type) {
    final typeLower = type.toLowerCase();
    if (typeLower.contains('cash') || typeLower.contains('espèces')) {
      return Icons.money;
    } else if (typeLower.contains('bank') || typeLower.contains('banque')) {
      return Icons.account_balance;
    } else if (typeLower.contains('mobile') || typeLower.contains('money')) {
      return Icons.phone_android;
    } else if (typeLower.contains('pickup') || typeLower.contains('retrait')) {
      return Icons.store;
    } else {
      return Icons.account_balance_wallet;
    }
  }
}
