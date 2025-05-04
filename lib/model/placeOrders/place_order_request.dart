
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class PlaceOrderRequest {
  PlaceOrderItem? item;

  PlaceOrderRequest({this.item});

  PlaceOrderRequest.fromJson(Map<String, dynamic> json) {
    item = json['item'] != null ? new PlaceOrderItem.fromJson(json['item']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.item != null) {
      data['item'] = this.item!.toJson();
    }
    return data;
  }
}

class PlaceOrderItem {
  String? productId;

  PlaceOrderItem({this.productId});

  PlaceOrderItem.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    return data;
  }
}