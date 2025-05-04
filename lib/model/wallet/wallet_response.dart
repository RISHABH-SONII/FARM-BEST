
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()class WalletResponse {
  WalletData? data;

  WalletResponse({this.data});

  WalletResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new WalletData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class WalletData {
  List<Transactions>? transactions;
  Wallet? wallet;

  WalletData({this.transactions, this.wallet});

  WalletData.fromJson(Map<String, dynamic> json) {
    if (json['transactions'] != null) {
      transactions = <Transactions>[];
      json['transactions'].forEach((v) {
        transactions!.add(new Transactions.fromJson(v));
      });
    }
    wallet =
    json['wallet'] != null ? new Wallet.fromJson(json['wallet']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.transactions != null) {
      data['transactions'] = this.transactions!.map((v) => v.toJson()).toList();
    }
    if (this.wallet != null) {
      data['wallet'] = this.wallet!.toJson();
    }
    return data;
  }
}

class Transactions {
  double? amount;
  String? date;
  String? id;
  String? notes;
  String? status;
  String? type;

  Transactions(
      {this.amount, this.date, this.id, this.notes, this.status, this.type});

  Transactions.fromJson(Map<String, dynamic> json) {
    amount = json['amount'].toDouble();
    date = json['date'];
    id = json['id'];
    notes = json['notes'];
    status = json['status'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['date'] = this.date;
    data['id'] = this.id;
    data['notes'] = this.notes;
    data['status'] = this.status;
    data['type'] = this.type;
    return data;
  }
}

class Wallet {
  double? balance;
  String? id;
  List<int>? topups;

  Wallet({this.balance, this.id, this.topups});

  Wallet.fromJson(Map<String, dynamic> json) {
    balance = json['balance'].toDouble();
    id = json['id'];
    topups = json['topups'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['balance'] = this.balance;
    data['id'] = this.id;
    data['topups'] = this.topups;
    return data;
  }
}