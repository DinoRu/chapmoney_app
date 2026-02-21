/// Données nécessaires pour le preview
class TransferPreviewData {
  final String fromCountryId;
  final String toCountryId;
  final String fromCountryName;
  final String toCountryName;
  final String fromCountryIso;
  final String toCountryIso;
  final double amount;
  final bool includeFee;
  final String paymentTypeId;
  final String paymentTypeName;
  final String receivingTypeId;
  final String receivingTypeName;
  final String recipientName;
  final String recipientPhone;

  const TransferPreviewData({
    required this.fromCountryId,
    required this.toCountryId,
    required this.fromCountryName,
    required this.toCountryName,
    required this.fromCountryIso,
    required this.toCountryIso,
    required this.amount,
    required this.includeFee,
    required this.paymentTypeId,
    required this.paymentTypeName,
    required this.receivingTypeId,
    required this.receivingTypeName,
    required this.recipientName,
    required this.recipientPhone,
  });
}
