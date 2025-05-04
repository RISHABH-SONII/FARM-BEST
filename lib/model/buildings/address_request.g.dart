// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressRequest _$AddressRequestFromJson(Map<String, dynamic> json) =>
    AddressRequest(
      building_name: json['building_name'] as String?,
      block: json['block'] as String?,
      flatNumber: json['flat_number'] as String?,
      address: json['address'] as String?,
      landmark: json['landmark'] as String?,
      area_id: json['area_id'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      type: json['type'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$AddressRequestToJson(AddressRequest instance) =>
    <String, dynamic>{
      'area_id': instance.area_id,
      'lat': instance.lat,
      'lng': instance.lng,
      'type': instance.type,
      'building_name': instance.building_name,
      'block': instance.block,
      'flat_number': instance.flatNumber,
      'landmark': instance.landmark,
      'address': instance.address,
      'name': instance.name,
    };
