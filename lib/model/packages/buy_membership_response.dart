
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class BuyMembershipResponse {
  Data? data;

  BuyMembershipResponse({this.data});

  BuyMembershipResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

/*class Data {
  bool? active;
  int? expiresAt;
  String? id;

  Data({this.active, this.expiresAt, this.id});

  Data.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    expiresAt = json['expires_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['expires_at'] = this.expiresAt;
    data['id'] = this.id;
    return data;
  }
}*/


class Data {
  String? displayOrderId;
  String? orderId;
  String? paymentUrl;
  String? status;
  String? paymentId;
  String? deliveryDate;
  String? razorpayOrderId;

  Data({this.displayOrderId, this.orderId, this.paymentUrl, this.status, this.paymentId, this.razorpayOrderId});

  Data.fromJson(Map<String, dynamic> json) {
    displayOrderId = json['display_order_id'];
    orderId = json['order_id'];
    paymentUrl = json['payment_url'];
    status = json['status'];
    paymentId = json['payment_id'];
    deliveryDate = json['delivery_date'];
    razorpayOrderId = json['razorpay_order_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['display_order_id'] = this.displayOrderId;
    data['order_id'] = this.orderId;
    data['payment_url'] = this.paymentUrl;
    data['status'] = this.status;
    data['payment_id'] = this.paymentId;
    data['delivery_date'] = this.deliveryDate;
    data['razorpay_order_id'] = this.razorpayOrderId;
    return data;
  }
}