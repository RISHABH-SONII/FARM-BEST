
import 'package:json_annotation/json_annotation.dart';

import 'new_package_response.dart';

//part 'packages_response.g.dart';
/*
@JsonSerializable()
class PackagesResponse {

  Map<String, SubscriptionData>? data;

  PackagesResponse({required this.data});

  PackagesResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = Map<String, dynamic>.from(json['data']).map(
            (key, value) => MapEntry(key, SubscriptionData.fromJson(value)),
      );
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (data != null) {
      json['data'] = data?.map((key, value) => MapEntry(key, value?.toJson()));
    }
    return json;
  }

}*/

class SubscriptionData {
  List<Coupon>? coupons;
  List<Plans>? plans;

  SubscriptionData({this.coupons, this.plans});

  SubscriptionData.fromJson(Map<String, dynamic> json) {
    coupons = (json['coupons'] as List).map((item) => Coupon.fromJson(item)).toList();
    plans = (json['plans'] as List).map((item) => Plans.fromJson(item)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = Map<String, dynamic>();
    json['coupons'] = coupons?.map((coupon) => coupon.toJson()).toList();
    json['plans'] = plans?.map((plan) => plan.toJson()).toList();
    return json;
  }
}

class Plans {
  //String? type;
  double? amount;
  double? couponSaving;
  String? description;
  String? id;
  String? notes;
  String? offerText;
  double? originalPrice;
  bool? popularTag;
  String? title;
  int? validity;
  String? warning;
  Points? points;
  String? displayTitle;
  String? renewableNotes;

  Plans(
      {this.amount,
        this.couponSaving,
        this.description,
        this.id,
        this.notes,
        this.offerText,
        this.originalPrice,
        this.popularTag,
        this.title,
        this.validity,
        this.warning,
        this.points,
        this.displayTitle,
        this.renewableNotes,
      });

  Plans.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    couponSaving = json['coupon_saving'];
    description = json['description'];
    id = json['id'];
    notes = json['notes'];
    offerText = json['offer_text'];
    originalPrice = json['original_price'];
    popularTag = json['popular_tag'];
    title = json['title'];
    validity = json['validity'];
    warning = json['warning'];
    points = Points.fromJson(json['points']);
    displayTitle = json['display_title'];
    renewableNotes = json['renewable_notes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['coupon_saving'] = this.couponSaving;
    data['description'] = this.description;
    data['id'] = this.id;
    data['notes'] = this.notes;
    data['offer_text'] = this.offerText;
    data['original_price'] = this.originalPrice;
    data['popular_tag'] = this.popularTag;
    data['title'] = this.title;
    data['validity'] = this.validity;
    data['warning'] = this.warning;
    data['points'] = this.points?.toJson();
    data['display_title'] = this.displayTitle;
    data['renewable_notes'] = this.renewableNotes;
    return data;
  }
}

class Coupon {
  bool? active;
  bool? applied;
  String? code;
  String? id;
  String? text;
  bool? applyAllowed;

  Coupon({
    this.active,
    this.applied,
    this.code,
    this.id,
    this.text,
    this.applyAllowed
  });

  Coupon.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    applied = json['applied'];
    code = json['code'];
    id = json['id'];
    text = json['text'];
    applyAllowed = json['apply_allowed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = Map<String, dynamic>();
    json['active'] = active;
    json['applied'] = applied;
    json['code'] = code;
    json['id'] = id;
    json['text'] = text;
    json['apply_allowed'] = applyAllowed;
    return json;
  }
}
