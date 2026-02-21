// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CountryWithMethodsImpl _$$CountryWithMethodsImplFromJson(
  Map<String, dynamic> json,
) => _$CountryWithMethodsImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  codeIso: json['code_iso'] as String,
  canSend: json['can_send'] as bool,
  phonePattern: json['phone_pattern'] as String?,
  currency: json['currency'] == null
      ? null
      : Currency.fromJson(json['currency'] as Map<String, dynamic>),
  paymentTypes:
      (json['payment_types'] as List<dynamic>?)
          ?.map((e) => PaymentType.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  receivingTypes:
      (json['receiving_types'] as List<dynamic>?)
          ?.map((e) => ReceivingType.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$CountryWithMethodsImplToJson(
  _$CountryWithMethodsImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'code_iso': instance.codeIso,
  'can_send': instance.canSend,
  'phone_pattern': instance.phonePattern,
  'currency': instance.currency,
  'payment_types': instance.paymentTypes,
  'receiving_types': instance.receivingTypes,
};

_$PaymentTypeImpl _$$PaymentTypeImplFromJson(Map<String, dynamic> json) =>
    _$PaymentTypeImpl(
      id: json['id'] as String,
      type: json['type'] as String,
      ownerFullName: json['owner_full_name'] as String,
      phoneNumber: json['phone_number'] as String?,
      accountNumber: json['account_number'] as String?,
      countryId: json['country_id'] as String,
    );

Map<String, dynamic> _$$PaymentTypeImplToJson(_$PaymentTypeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'owner_full_name': instance.ownerFullName,
      'phone_number': instance.phoneNumber,
      'account_number': instance.accountNumber,
      'country_id': instance.countryId,
    };

_$ReceivingTypeImpl _$$ReceivingTypeImplFromJson(Map<String, dynamic> json) =>
    _$ReceivingTypeImpl(
      id: json['id'] as String,
      type: json['type'] as String,
      countryId: json['country_id'] as String,
    );

Map<String, dynamic> _$$ReceivingTypeImplToJson(_$ReceivingTypeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'country_id': instance.countryId,
    };
