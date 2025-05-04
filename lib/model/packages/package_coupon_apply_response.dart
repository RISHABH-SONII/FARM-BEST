
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class PackageCouponApplyResponse {
  String? message;


  PackageCouponApplyResponse({this.message});

  PackageCouponApplyResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}

