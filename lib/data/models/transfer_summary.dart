// ============================================
// TRANSFER SUMMARY DATA MODEL
// ============================================

import '../../pages/blocs/transfer/transfer_bloc.dart';
import 'country_models.dart';

class TransferSummaryData {
  final CountryWithMethods sendCountry;
  final CountryWithMethods receiveCountry;
  final double sendAmount;
  final double receiveAmount;
  final bool includeFees;
  final PaymentType selectedPaymentMethod;
  final ReceivingType selectedReceivingMethod;
  final String recipientFirstName;
  final String recipientLastName;
  final String recipientPhone;

  TransferSummaryData({
    required this.sendCountry,
    required this.receiveCountry,
    required this.sendAmount,
    required this.receiveAmount,
    required this.includeFees,
    required this.selectedPaymentMethod,
    required this.selectedReceivingMethod,
    required this.recipientFirstName,
    required this.recipientLastName,
    required this.recipientPhone,
  });

  // Factory pour créer depuis TransferBloc Ready state
  factory TransferSummaryData.fromTransferState(Validated state) {
    return TransferSummaryData(
      sendCountry: state.sendCountry,
      receiveCountry: state.receiveCountry,
      sendAmount: state.sendAmount,
      receiveAmount: state.receiveAmount,
      includeFees: state.includeFees,
      selectedPaymentMethod: state.selectedPaymentMethod,
      selectedReceivingMethod: state.selectedReceivingMethod,
      recipientFirstName: state.recipientFirstName,
      recipientLastName: state.recipientLastName,
      recipientPhone: state.recipientPhone,
    );
  }
}
