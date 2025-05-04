
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class CategoriesAndProducts {
  List<CategoryProductData>? data;

  CategoriesAndProducts({this.data});

  CategoriesAndProducts.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CategoryProductData>[];
      json['data'].forEach((v) {
        data!.add(new CategoryProductData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CategoryProductData {
  Category? category;
  int? count;
  List<Products>? products;

  CategoryProductData({this.category, this.count, this.products});

  CategoryProductData.fromJson(Map<String, dynamic> json) {
    category = json['category'] != null
        ? new Category.fromJson(json['category'])
        : null;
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
    if (this.category != null) {
      data['category'] = this.category!.toJson();
    }
    data['count'] = this.count;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Category {
  String? image;
  String? title;

  Category({this.image, this.title});

  Category.fromJson(Map<String, dynamic> json) {
    image = json['image'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['image'] = this.image;
    data['title'] = this.title;
    return data;
  }
}

class Products {
  bool? active;
  String? name;
  int? count;
  String? category;
  String? productId;
  String? image;
  double? marketPrice;
  double? maxWeight;
  String? maxWeightUnit;
  double? minWeight;
  String? minWeightUnit;
  Price? price;
  int customQuantity = 0;
  int? piece;
  String? status;
  String? orderItemId;

  Products(
      {this.active,
        this.count,
        this.category,
        this.productId,
        this.image,
        this.marketPrice,
        this.piece,
        this.maxWeight,
        this.maxWeightUnit,
        this.minWeight,
        this.minWeightUnit,
        this.name,
        this.price,
        this.status,
        this.orderItemId,
      });

  Products.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    count = json['count'];
    category = json['category'];
    productId = json['product_id'];
    piece = json['piece'];
    image = json['image'];
    marketPrice = json['market_price'];
    maxWeight = json['max_weight']?.toDouble();
    maxWeightUnit = json['max_weight_unit'];
    minWeight = json['min_weight']?.toDouble();
    minWeightUnit = json['min_weight_unit'];
    name = json['name'];
    price = json['price'] != null ? new Price.fromJson(json['price']) : null;
    status = json['status'];
    orderItemId = json['order_item_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['count'] = this.count;
    data['category'] = this.category;
    data['piece'] = this.piece;
    data['product_id'] = this.productId;
    data['image'] = this.image;
    data['market_price'] = this.marketPrice;
    data['max_weight'] = this.maxWeight;
    data['max_weight_unit'] = this.maxWeightUnit;
    data['min_weight'] = this.minWeight;
    data['min_weight_unit'] = this.minWeightUnit;
    data['order_item_id'] = this.orderItemId;
    data['name'] = this.name;
    if (this.price != null) {
      data['price'] = this.price!.toJson();
    }
    data['status'] = this.status;
    return data;
  }
}


class Price {
  double? marketPrice;
  String? offer;
  double? price;
  double? totalPrice;
  double? priceWithCoin;

  Price(
      {this.marketPrice,
        this.offer,
        this.price,
        this.totalPrice,
        this.priceWithCoin,
      });

  Price.fromJson(Map<String, dynamic> json) {
    marketPrice = json['market_price'].toDouble();
    offer = json['offer'];
    price = json['price'].toDouble();
    totalPrice = json['total_price'].toDouble();
    priceWithCoin = json['price_with_coin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['market_price'] = this.marketPrice;
    data['offer'] = this.offer;
    data['price'] = this.price;
    data['total_price'] = this.totalPrice;
    data['price_with_coin'] = this.priceWithCoin;
    return data;
  }
}
