// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileDto _$ProfileDtoFromJson(Map<String, dynamic> json) => _ProfileDto(
  id: (json['id'] as num).toInt(),
  firstName: json['name'] as String?,
  lastName: json['first_name'] as String?,
  middleName: json['middle_name'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  image: json['image'] as String?,
  consent1: json['consent1'] == null ? false : _asBool(json['consent1']),
  consent2: json['consent2'] == null ? false : _asBool(json['consent2']),
  consent3: json['consent3'] == null ? false : _asBool(json['consent3']),
);

Map<String, dynamic> _$ProfileDtoToJson(_ProfileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.firstName,
      'first_name': instance.lastName,
      'middle_name': instance.middleName,
      'phone': instance.phone,
      'email': instance.email,
      'image': instance.image,
      'consent1': instance.consent1,
      'consent2': instance.consent2,
      'consent3': instance.consent3,
    };

_ProfileCountsDto _$ProfileCountsDtoFromJson(Map<String, dynamic> json) =>
    _ProfileCountsDto(
      wishlist: (json['wishlist'] as num?)?.toInt() ?? 0,
      tickets: (json['tickets'] as num?)?.toInt() ?? 0,
      cars: (json['cars'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ProfileCountsDtoToJson(_ProfileCountsDto instance) =>
    <String, dynamic>{
      'wishlist': instance.wishlist,
      'tickets': instance.tickets,
      'cars': instance.cars,
    };
