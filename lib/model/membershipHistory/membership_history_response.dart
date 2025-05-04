
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:json_annotation/json_annotation.dart';


class MembershipHistoryResponse {
  List<MembershipHistory>? data;

  MembershipHistoryResponse({required this.data});

  MembershipHistoryResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = List<MembershipHistory>.from(json['data'].map((item) => MembershipHistory.fromJson(item)));
    } else {
      data = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    dataMap['data'] = data?.map((item) => item.toJson()).toList();
    return dataMap;
  }
}

class MembershipHistory {
  bool active;
  int activeAt;
  String? couponCode;
  int expiresAt;
  String id;
  Plans package;
  String saved;
  String status;
  int totalOrders;
  double? totalPrice;
  double? totalSpends;
  double? couponSaving;

  MembershipHistory({
    required this.active,
    required this.activeAt,
    this.couponCode,
    required this.expiresAt,
    required this.id,
    required this.package,
    required this.saved,
    required this.status,
    required this.totalOrders,
    this.totalPrice,
    required this.totalSpends,
    required this.couponSaving,
  });

  MembershipHistory.fromJson(Map<String, dynamic> json)
      : active = json['active'],
        activeAt = json['active_at'],
        couponCode = json['coupon_code'],
        expiresAt = json['expires_at'],
        id = json['id'],
        package = Plans.fromJson(json['package']),
        saved = json['saved'],
        status = json['status'],
        totalOrders = json['total_orders'],
        totalPrice = json['total_price'],
        totalSpends = json['total_spends'],
        couponSaving = json['coupon_saving'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> itemMap = {};
    itemMap['active'] = active;
    itemMap['active_at'] = activeAt;
    itemMap['coupon_code'] = couponCode;
    itemMap['expires_at'] = expiresAt;
    itemMap['id'] = id;
    itemMap['package'] = package.toJson();
    itemMap['saved'] = saved;
    itemMap['status'] = status;
    itemMap['total_orders'] = totalOrders;
    itemMap['total_price'] = totalPrice;
    itemMap['total_spends'] = totalSpends;
    itemMap['coupon_saving'] = couponSaving;
    return itemMap;
  }
}
