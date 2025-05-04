
import '../categoriesAndProducts/categories_and_products_response.dart';

class CheckoutProductResponse {
  Data data;

  CheckoutProductResponse({required this.data});

  factory CheckoutProductResponse.fromJson(Map<String, dynamic> json) {
    return CheckoutProductResponse(data: Data.fromJson(json['data']));
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
    };
  }
}

class Data {
  List<Products> products;

  Data({required this.products});

  factory Data.fromJson(Map<String, dynamic> json) {
    var productList = json['products'] as List<dynamic>;
    List<Products> productsList =
    productList.map((e) => Products.fromJson(e)).toList();

    return Data(products: productsList);
  }

  Map<String, dynamic> toJson() {
    return {
      'products': products.map((e) => e.toJson()).toList(),
    };
  }
}

/*class Product {
  bool active;
  String category;
  int count;
  String image;
  double maxWeight;
  String maxWeightUnit;
  double minWeight;
  String minWeightUnit;
  String name;
  Price price;
  String productId;

  Product({
    required this.active,
    required this.category,
    required this.count,
    required this.image,
    required this.maxWeight,
    required this.maxWeightUnit,
    required this.minWeight,
    required this.minWeightUnit,
    required this.name,
    required this.price,
    required this.productId,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      active: json['active'],
      category: json['category'],
      count: json['count'],
      image: json['image'],
      maxWeight: json['max_weight'],
      maxWeightUnit: json['max_weight_unit'],
      minWeight: json['min_weight'],
      minWeightUnit: json['min_weight_unit'],
      name: json['name'],
      price: Price.fromJson(json['price']),
      productId: json['product_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'active': active,
      'category': category,
      'count': count,
      'image': image,
      'max_weight': maxWeight,
      'max_weight_unit': maxWeightUnit,
      'min_weight': minWeight,
      'min_weight_unit': minWeightUnit,
      'name': name,
      'price': price.toJson(),
      'product_id': productId,
    };
  }
}

class Price {
  double marketPrice;
  String offer;
  double price;
  double priceWithCoin;
  double totalPrice;

  Price({
    required this.marketPrice,
    required this.offer,
    required this.price,
    required this.priceWithCoin,
    required this.totalPrice,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      marketPrice: json['market_price'],
      offer: json['offer'],
      price: json['price'],
      priceWithCoin: json['price_with_coin'],
      totalPrice: json['total_price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'market_price': marketPrice,
      'offer': offer,
      'price': price,
      'price_with_coin': priceWithCoin,
      'total_price': totalPrice,
    };
  }
}*/
