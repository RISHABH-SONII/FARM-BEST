// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buildings_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BuildingsResponse _$BuildingsResponseFromJson(Map<String, dynamic> json) =>
    BuildingsResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BuildingData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BuildingsResponseToJson(BuildingsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
