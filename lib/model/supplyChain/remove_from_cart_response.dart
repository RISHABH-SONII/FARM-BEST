

import 'package:json_annotation/json_annotation.dart';

import 'cart_list_response.dart';

@JsonSerializable()
class RemoveFromCartResponse {
  CartData? data;

  RemoveFromCartResponse({this.data});

  RemoveFromCartResponse.fromJson(Map<String, dynamic> json) {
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

/*
class Data {
  List<Items>? items;
  int? totalItems;
  double? totalMarketPrice;
  double? totalPrice;

  Data({this.items, this.totalItems, this.totalMarketPrice, this.totalPrice});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
    totalItems = json['total_items'];
    totalMarketPrice = json['total_market_price'];
    totalPrice = json['total_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['total_items'] = this.totalItems;
    data['total_market_price'] = this.totalMarketPrice;
    data['total_price'] = this.totalPrice;
    return data;
  }
}*/
