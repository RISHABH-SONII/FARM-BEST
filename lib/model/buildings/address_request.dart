import 'package:json_annotation/json_annotation.dart';

part 'address_request.g.dart';

@JsonSerializable()
class AddressRequest {
  AddressRequest(
      {this.building_name,
      this.block,
      this.flatNumber,
      this.address,
      this.landmark,
      this.area_id,
      required this.lat,
      required this.lng,
      required this.type,
      required this.name});

  @JsonKey(name: 'area_id')
  String? area_id;
  @JsonKey(name: 'lat')
  double? lat;
  @JsonKey(name: 'lng')
  double? lng;
  @JsonKey(name: 'type')
  String? type;
  @JsonKey(name: 'building_name')
  String? building_name;
  @JsonKey(name: 'block')
  String? block;
  @JsonKey(name: 'flat_number')
  String? flatNumber;
  @JsonKey(name: 'landmark')
  String? landmark;
  @JsonKey(name: 'address')
  String? address;
  @JsonKey(name: 'name')
  String? name;

  factory AddressRequest.fromJson(Map<String, dynamic> json) =>
      _$AddressRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddressRequestToJson(this);
}
