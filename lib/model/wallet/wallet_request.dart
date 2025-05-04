
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class WalletRequest {
  int? amount;

  WalletRequest({this.amount});

  WalletRequest.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    return data;
  }
}