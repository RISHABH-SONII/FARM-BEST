
import 'package:bakulfresh/model/categoriesAndProducts/categories_and_products_response.dart';
import 'package:bakulfresh/model/home/rewards_response.dart';
import 'package:json_annotation/json_annotation.dart';

import 'cart_list_response.dart';

@JsonSerializable()
class PriceDetailResponse {
  Data? data;

  PriceDetailResponse({this.data});

  PriceDetailResponse.fromJson(Map<String, dynamic> json) {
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

class Data {
  String? deliveryDate;
  List<Products>? items;
  int? membershipExpiresAt;
  MembershipPlan? membershipPlan;
  PriceDetail? priceDetail;
  int? totalItems;
  double? totalMarketPrice;
  double? totalPrice;
  User? user;

  Data(
      {this.deliveryDate,
        this.items,
        this.membershipExpiresAt,
        this.membershipPlan,
        this.priceDetail,
        this.totalItems,
        this.totalMarketPrice,
        this.totalPrice,
        this.user});

  Data.fromJson(Map<String, dynamic> json) {
    deliveryDate = json['delivery_date'];
    if (json['items'] != null) {
      items = <Products>[];
      json['items'].forEach((v) {
        items!.add(new Products.fromJson(v));
      });
    }
    membershipExpiresAt = json['membership_expires_at'];
    membershipPlan = json['membership_plan'] != null
        ? new MembershipPlan.fromJson(json['membership_plan'])
        : null;

    priceDetail = json['price_detail'] != null
        ? new PriceDetail.fromJson(json['price_detail'])
        : null;
    totalItems = json['total_items'];
    totalMarketPrice = json['total_market_price'];
    totalPrice = json['total_price'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['delivery_date'] = this.deliveryDate;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['membership_expires_at'] = this.membershipExpiresAt;
    if (this.membershipPlan != null) {
      data['membership_plan'] = this.membershipPlan!.toJson();
    }

    if (this.priceDetail != null) {
      data['price_detail'] = this.priceDetail!.toJson();
    }
    data['total_items'] = this.totalItems;
    data['total_market_price'] = this.totalMarketPrice;
    data['total_price'] = this.totalPrice;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class MembershipPlan {
  double? amount;
  String? description;

  MembershipPlan({this.amount, this.description});

  MembershipPlan.fromJson(Map<String, dynamic> json) {
    amount = json['amount'].toDouble();
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['description'] = this.description;
    return data;
  }
}


/*class Price {
  double? marketPrice;
  String? offer;
  double? price;
  double? totalPrice;
  String? unit;
  int? weight;

  Price(
      {this.marketPrice,
        this.offer,
        this.price,
        this.totalPrice,
        this.unit,
        this.weight});

  Price.fromJson(Map<String, dynamic> json) {
    marketPrice = json['market_price'].toDouble();
    offer = json['offer'];
    price = json['price'].toDouble();
    totalPrice = json['total_price'].toDouble();
    unit = json['unit'];
    weight = json['weight'];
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
}*/


class PriceDetail {
  DeliveryCharges? deliveryCharges;
  Discount? discount;
  DeliveryCharges? packagingFee;
  WalletPayment? walletPayment;
  CoinPayment? coinPayment;

  PriceDetail(
      {this.deliveryCharges,
        this.discount,
        this.packagingFee,
        this.walletPayment,
        this.coinPayment,
      });

  PriceDetail.fromJson(Map<String, dynamic> json) {
    deliveryCharges = json['delivery_charges'] != null
        ? new DeliveryCharges.fromJson(json['delivery_charges'])
        : null;
    discount = json['discount'] != null
        ? new Discount.fromJson(json['discount'])
        : null;
    packagingFee = json['packaging_fee'] != null
        ? new DeliveryCharges.fromJson(json['packaging_fee'])
        : null;
    walletPayment = json['wallet_payment'] != null
        ? new WalletPayment.fromJson(json['wallet_payment'])
        : null;
    coinPayment = json['coin_payment'] != null
        ? new CoinPayment.fromJson(json['coin_payment'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.deliveryCharges != null) {
      data['delivery_charges'] = this.deliveryCharges!.toJson();
    }
    if (this.discount != null) {
      data['discount'] = this.discount!.toJson();
    }
    if (this.packagingFee != null) {
      data['packaging_fee'] = this.packagingFee!.toJson();
    }
    if (this.walletPayment != null) {
      data['wallet_payment'] = this.walletPayment!.toJson();
    }
    if (this.coinPayment != null) {
      data['coin_payment'] = this.coinPayment!.toJson();
    }
    return data;
  }
}

class DeliveryCharges {
  double? marketPrice;
  double? price;

  DeliveryCharges({this.marketPrice, this.price});

  DeliveryCharges.fromJson(Map<String, dynamic> json) {
    marketPrice = json['market_price'].toDouble();
    price = json['price'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['market_price'] = this.marketPrice;
    data['price'] = this.price;
    return data;
  }
}

class Discount {
  String? coupon;
  double? price;

  Discount({this.coupon, this.price});

  Discount.fromJson(Map<String, dynamic> json) {
    coupon = json['coupon'];
    price = json['price'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['coupon'] = this.coupon;
    data['price'] = this.price;
    return data;
  }
}

class WalletPayment {
  double? amount;

  WalletPayment({this.amount});

  WalletPayment.fromJson(Map<String, dynamic> json) {
    amount = json['amount'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    return data;
  }
}

class CoinPayment {
  double? amount;

  CoinPayment({this.amount});

  CoinPayment.fromJson(Map<String, dynamic> json) {
    amount = json['amount'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    return data;
  }
}

class User {
  AddressPriceDetail? address;
  String? name;
  Wallet? wallet;
  Coin? coin;

  User({this.address, this.name, this.wallet, this.coin});

  User.fromJson(Map<String, dynamic> json) {
    address =
    json['address'] != null ? new AddressPriceDetail.fromJson(json['address']) : null;
    name = json['name'];
    wallet = json['wallet'] != null ? new Wallet.fromJson(json['wallet']) : null;
    coin = json['coin'] != null ? new Coin.fromJson(json['coin']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['name'] = this.name;
    if (this.wallet != null) {
      data['wallet'] = this.wallet!.toJson();
    }
    if (this.coin != null) {
      data['coin'] = this.coin!.toJson();
    }
    return data;
  }
}

class AddressPriceDetail {
  String? block;
  Building? building;
  String? flatNumber;

  AddressPriceDetail({this.block, this.building, this.flatNumber});

  AddressPriceDetail.fromJson(Map<String, dynamic> json) {
    block = json['block'];
    building = json['building'] != null
        ? new Building.fromJson(json['building'])
        : null;
    flatNumber = json['flat_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['block'] = this.block;
    if (this.building != null) {
      data['building'] = this.building!.toJson();
    }
    data['flat_number'] = this.flatNumber;
    return data;
  }
}

class Building {
  String? address;
  String? city;
  String? id;
  String? name;

  Building({this.address, this.city, this.id, this.name});

  Building.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    city = json['city'];
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address'] = this.address;
    data['city'] = this.city;
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}

class Wallet {
  double? balance;
  String? id;

  Wallet({this.balance, this.id});

  Wallet.fromJson(Map<String, dynamic> json) {
    balance = json['balance'].toDouble();
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['balance'] = this.balance;
    data['id'] = this.id;
    return data;
  }
}