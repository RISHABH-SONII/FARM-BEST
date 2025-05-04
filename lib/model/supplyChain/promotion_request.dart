
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class PromotionRequest {
  String? orderId;
  String? promo_id;

  PromotionRequest({this.orderId, this.promo_id});
  //PromotionRequest({this.promoCode, this.membershipPlanId});

  PromotionRequest.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    promo_id = json['promo_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['promo_id'] = this.promo_id;
    return data;
  }
}