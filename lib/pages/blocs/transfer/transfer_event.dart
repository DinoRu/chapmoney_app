part of 'transfer_bloc.dart';

@freezed
class TransferEvent with _$TransferEvent {
  /// Initialiser le transfert avec les pays disponibles
  const factory TransferEvent.initialize() = _Initialize;

  /// Mettre à jour le pays d'envoi
  const factory TransferEvent.updateSendCountry(CountryWithMethods country) =
      _UpdateSendCountry;

  /// Mettre à jour le pays de réception
  const factory TransferEvent.updateReceiveCountry(CountryWithMethods country) =
      _UpdateReceiveCountry;

  /// Mettre à jour le montant à envoyer
  const factory TransferEvent.updateSendAmount(double amount) =
      _UpdateSendAmount;

  /// Mettre à jour le montant à recevoir
  const factory TransferEvent.updateReceiveAmount(double amount) =
      _UpdateReceiveAmount;

  /// Basculer l'inclusion des frais
  const factory TransferEvent.toggleIncludeFees() = _ToggleIncludeFees;

  /// Sélectionner une méthode de paiement
  const factory TransferEvent.selectPaymentMethod(PaymentType paymentMethod) =
      _SelectPaymentMethod;

  /// Sélectionner une méthode de réception
  const factory TransferEvent.selectReceivingMethod(
    ReceivingType receivingMethod,
  ) = _SelectReceivingMethod;

  /// Mettre à jour le prénom du destinataire
  const factory TransferEvent.updateRecipientFirstName(String firstName) =
      _UpdateRecipientFirstName;

  /// Mettre à jour le nom du destinataire
  const factory TransferEvent.updateRecipientLastName(String lastName) =
      _UpdateRecipientLastName;

  /// Mettre à jour le numéro de téléphone du destinataire
  const factory TransferEvent.updateRecipientPhone(String phone) =
      _UpdateRecipientPhone;

  /// Valider et continuer
  const factory TransferEvent.validateAndContinue() = _ValidateAndContinue;

  /// Réinitialiser le transfert
  const factory TransferEvent.reset() = _Reset;

  /// ✅ NOUVEAU: Restaure l'état Ready après retour de la preview page
  /// Quand l'user revient en arrière, on passe de Validated → Ready
  /// pour que toutes les données restent intactes.
  const factory TransferEvent.restoreReady() = _RestoreReady;
}
