import '../../data/models/transfer_summary.dart';
import '../../pages/blocs/transfer/transfer_bloc.dart';

extension TransferStateToSummaryData on Validated {
  TransferSummaryData toSummaryData() {
    return TransferSummaryData(
      sendCountry: sendCountry,
      receiveCountry: receiveCountry,
      sendAmount: sendAmount,
      receiveAmount: receiveAmount,
      includeFees: includeFees,
      selectedPaymentMethod: selectedPaymentMethod,
      selectedReceivingMethod: selectedReceivingMethod,
      recipientFirstName: recipientFirstName,
      recipientLastName: recipientLastName,
      recipientPhone: recipientPhone,
    );
  }
}
