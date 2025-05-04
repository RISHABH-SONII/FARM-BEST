
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class PackageCouponApplyRequest {
  String? promoCode;
  String? membershipPlanId;
  Coupon? coupon;
  String? orderId;

  PackageCouponApplyRequest({this.promoCode, this.membershipPlanId, this.coupon, this.orderId});

  PackageCouponApplyRequest.fromJson(Map<String, dynamic> json) {
    promoCode = json['promo_code'];
    membershipPlanId = json['membership_plan_id'];
    orderId = json['order_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (promoCode != null) {
      data['promo_code'] = promoCode;
      data['membership_plan_id'] = membershipPlanId;
      data['order_id'] = orderId;
    }
    return data;
  }
}
