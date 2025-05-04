import 'package:json_annotation/json_annotation.dart';

part 'register_response.g.dart';

@JsonSerializable()
class RegisterResponse {
  RegisterResponse({this.mobileNumber, required this.message});

  @JsonKey(name: 'message')
  final String message;

  String? mobileNumber;

  factory RegisterResponse.fromJson( Map<String, dynamic> json) =>
      _$RegisterResponseFromJson(json);
}
