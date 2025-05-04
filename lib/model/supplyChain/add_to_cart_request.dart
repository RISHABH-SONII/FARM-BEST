
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class AddToCartRequest {
  ItemRequest? item;

  AddToCartRequest({this.item});

  AddToCartRequest.fromJson(Map<String, dynamic> json) {
    item = json['item'] != null ? new ItemRequest.fromJson(json['item']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.item != null) {
      data['item'] = this.item!.toJson();
    }
    return data;
  }
}

@JsonSerializable()
class ItemRequest {
  String? productId;

  ItemRequest({this.productId});

  ItemRequest.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    return data;
  }
}