// To parse this JSON data, do
//
//     final verifyOtpResponse = verifyOtpResponseFromJson(jsonString);

import 'dart:convert';

VerifyOtpResponse verifyOtpResponseFromJson(String str) => VerifyOtpResponse.fromJson(json.decode(str));

String verifyOtpResponseToJson(VerifyOtpResponse data) => json.encode(data.toJson());

class VerifyOtpResponse {
  VerifyOtpData data;
  bool address;

  VerifyOtpResponse({
    required this.data,
    required this.address,
  });

  // factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) => VerifyOtpResponse(
  //   data: json["data"],
  //   address: json["address"]??false,
  // );

  // Factory constructor to handle the JSON conversion
  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) => VerifyOtpResponse(
    data: VerifyOtpData.fromJson(json['data'] as Map<String, dynamic>), // Corrected to use fromJson for nested object
    address: json["address"] ?? false,
  );
  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
    "address": address,
  };
}

class VerifyOtpData {
  String accessToken;

  VerifyOtpData({
    required this.accessToken,
  });

  factory VerifyOtpData.fromJson(Map<String, dynamic> json) => VerifyOtpData(
    accessToken: json["access_token"]??"",
  );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
  };
}
