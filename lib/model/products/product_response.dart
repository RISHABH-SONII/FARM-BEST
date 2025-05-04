

import 'package:json_annotation/json_annotation.dart';

import '../categoriesAndProducts/categories_and_products_response.dart';

part 'product_response.g.dart';

@JsonSerializable()
class ProductsResponse {
  ProductData? data;

  ProductsResponse({this.data});

  ProductsResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? ProductData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ProductData {
  int? count;
  List<Products>? products;

  ProductData({this.count, this.products});

  ProductData.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  bool? active;
  String? category;
  String? id;
  int? marketPrice;
  int? maxWeight;
  int? minWeight;
  String? name;
  String? offer;
  Price? price;

  Products(
      {this.active,
        this.category,
        this.id,
        this.marketPrice,
        this.maxWeight,
        this.minWeight,
        this.name,
        this.offer,
        this.price});

  Products.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    category = json['category'];
    id = json['id'];
    marketPrice = json['market_price'];
    maxWeight = json['max_weight'];
    minWeight = json['min_weight'];
    name = json['name'];
    offer = json['offer'];
    price = json['price'] != null ? new Price.fromJson(json['price']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['category'] = this.category;
    data['id'] = this.id;
    data['market_price'] = this.marketPrice;
    data['max_weight'] = this.maxWeight;
    data['min_weight'] = this.minWeight;
    data['name'] = this.name;
    data['offer'] = this.offer;
    if (this.price != null) {
      data['price'] = this.price!.toJson();
    }
    return data;
  }
}