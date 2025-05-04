
import 'package:bakulfresh/model/categoriesAndProducts/categories_and_products_response.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../model/supplyChain/cart_list_response.dart';

@JsonSerializable()
class MyOrderResponse {
  List<OrderData>? data;

  MyOrderResponse({this.data});

  MyOrderResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <OrderData>[];
      json['data'].forEach((v) {
        data!.add(new OrderData.fromJson(v));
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

class OrderData {
  String? id;
  List<Products>? items;
  String? orderDate;
  String? status;
  int? totalItems;
  double? totalMarketPrice;
  double? totalPrice;
  bool? needHelp;
  String? deliveryDate;
  bool? canCancel;
  String? orderId;

  OrderData(
      {this.id,
        this.items,
        this.orderDate,
        this.status,
        this.totalItems,
        this.totalMarketPrice,
        this.totalPrice,
        this.needHelp,
        this.deliveryDate,
        this.canCancel,
        this.orderId,
      });

  OrderData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    if (json['items'] != null) {
      items = <Products>[];
      json['items'].forEach((v) {
        items!.add(new Products.fromJson(v));
      });
    }
    orderDate = json['order_date'];
    status = json['status'];
    totalItems = json['total_items'];
    totalMarketPrice = json['total_market_price'];
    totalPrice = json['total_price'];
    needHelp = json['need_help'];
    deliveryDate = json['delivery_date'];
    canCancel = json['can_cancel'];
    orderId = json['order_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['order_date'] = this.orderDate;
    data['status'] = this.status;
    data['total_items'] = this.totalItems;
    data['total_market_price'] = this.totalMarketPrice;
    data['total_price'] = this.totalPrice;
    data['need_help'] = this.needHelp;
    data['delivery_date'] = this.deliveryDate;
    data['can_cancel'] = this.canCancel;
    data['order_id'] = this.orderId;
    return data;
  }
}
