
import 'package:bakulfresh/model/categoriesAndProducts/categories_and_products_response.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class CartListResponse {
  CartData? data;

  CartListResponse({this.data});

  CartListResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new CartData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class CartData {
  bool? allowedDailyOrder;
  Coupon? appliedPromotion;
  List<Products>? items;
  Plans? membershipPlan;
  String? orderId;
  String? delivery_message;
  List<Coupon>? coupon;
  List<Products>? recommendation;
  int? totalItems;
  double? totalMarketPrice;
  double? totalPrice;

  CartData({this.allowedDailyOrder, this.appliedPromotion, this.items, this.membershipPlan, this.delivery_message,
    this.orderId, this.coupon, this.recommendation, this.totalItems, this.totalMarketPrice, this.totalPrice});

  CartData.fromJson(Map<String, dynamic> json) {
    allowedDailyOrder = json['allowed_daily_order'];
    delivery_message = json['delivery_message'];
    appliedPromotion = json['applied_promotion'] != null
        ? new Coupon.fromJson(json['applied_promotion'])
        : null;
    if (json['items'] != null) {
      items = <Products>[];
      json['items'].forEach((v) {
        items!.add(new Products.fromJson(v));
      });
    }
    membershipPlan = json['membership_plan'] != null
        ? new Plans.fromJson(json['membership_plan'])
        : null;
    orderId = json['order_id'];
    if (json['promotions'] != null) {
      coupon = <Coupon>[];
      json['promotions'].forEach((v) {
        coupon!.add(new Coupon.fromJson(v));
      });
    }
    if (json['recommendation'] != null) {
      recommendation = <Products>[];
      json['recommendation'].forEach((v) {
        recommendation!.add(new Products.fromJson(v));
      });
    }
    totalItems = json['total_items'];
    totalMarketPrice = json['total_market_price'].toDouble();
    totalPrice = json['total_price'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['allowed_daily_order'] = this.allowedDailyOrder;
    data['delivery_message'] = this.delivery_message;
    if (this.appliedPromotion != null) {
      data['applied_promotion'] = this.appliedPromotion!.toJson();
    }
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    if (this.membershipPlan != null) {
      data['membership_plan'] = this.membershipPlan!.toJson();
    }
    data['order_id'] = this.orderId;
    if (this.coupon != null) {
      data['promotions'] = this.coupon!.map((v) => v.toJson()).toList();
    }
    if (this.recommendation != null) {
      data['recommendation'] =
          this.recommendation!.map((v) => v.toJson()).toList();
    }
    data['total_items'] = this.totalItems;
    data['total_market_price'] = this.totalMarketPrice;
    data['total_price'] = this.totalPrice;
    return data;
  }
}

class AppliedPromotion {

  bool? active;
  bool? applied;
  String? code;
  String? id;
  String? text;
  bool? applyAllowed;

  AppliedPromotion({
    this.active,
    this.applied,
    this.code,
    this.id,
    this.text,
    this.applyAllowed
  });

  AppliedPromotion.fromJson(Map<String, dynamic> json) {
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

/*class Items {
  bool? active;
  int? count;
  String? image;
  double? maxWeight;
  double? minWeight;
  String? name;
  Price? price;
  String? productId;
  String? category;

  Items(
      {this.active,
        this.count,
        this.image,
        this.maxWeight,
        this.minWeight,
        this.name,
        this.price,
        this.productId,
        this.category,
      });

  Items.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    count = json['count'];
    image = json['image'];
    maxWeight = json['max_weight']?.toDouble();
    minWeight = json['min_weight']?.toDouble();
    name = json['name'];
    price = json['price'] != null ? new Price.fromJson(json['price']) : null;
    productId = json['product_id'];
    category = json['category'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['count'] = this.count;
    data['image'] = this.image;
    data['max_weight'] = this.maxWeight;
    data['min_weight'] = this.minWeight;
    data['name'] = this.name;
    if (this.price != null) {
      data['price'] = this.price!.toJson();
    }
    data['product_id'] = this.productId;
    data['category'] = this.category;
    return data;
  }
}*/

class Price {
  double? marketPrice;
  String? offer;
  double? price;
  double? totalPrice;
  String? unit;
  double? weight;

  Price({this.marketPrice, this.offer, this.price, this.totalPrice, this.unit, this.weight});

  Price.fromJson(Map<String, dynamic> json) {
    marketPrice = json['market_price'];
    offer = json['offer'];
    price = json['price'].toDouble();
    totalPrice = json['total_price'];
    unit = json['unit'];
    weight = json['weight']?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['market_price'] = this.marketPrice;
    data['offer'] = this.offer;
    data['price'] = this.price;
    data['total_price'] = this.totalPrice;
    data['unit'] = this.unit;
    data['weight'] = this.weight;
    return data;
  }
}

/*class Promotions {
  bool? applyAllowed;
  String? description;
  String? id;
  String? name;

  Promotions({this.applyAllowed, this.description, this.id, this.name});

  Promotions.fromJson(Map<String, dynamic> json) {
    applyAllowed = json['apply_allowed'];
    description = json['description'];
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['apply_allowed'] = this.applyAllowed;
    data['description'] = this.description;
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}*/

/*
class Recommendation {
  bool? active;
  String? category;
  String? id;
  String? image;
  int? maxWeight;
  int? minWeight;
  String? name;
  Price? price;

  Recommendation(
      {this.active,
        this.category,
        this.id,
        this.image,
        this.maxWeight,
        this.minWeight,
        this.name,
        this.price});

  Recommendation.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    category = json['category'];
    id = json['id'];
    image = json['image'];
    maxWeight = json['max_weight'];
    minWeight = json['min_weight'];
    name = json['name'];
    price = json['price'] != null ? new Price.fromJson(json['price']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['category'] = this.category;
    data['id'] = this.id;
    data['image'] = this.image;
    data['max_weight'] = this.maxWeight;
    data['min_weight'] = this.minWeight;
    data['name'] = this.name;
    if (this.price != null) {
      data['price'] = this.price!.toJson();
    }
    return data;
  }
}*/
