

import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class RewardsResponse {
  RewardsData? data;

  RewardsResponse({this.data});

  RewardsResponse.fromJson(Map<String, dynamic>? json) {
    data = json?['data'] != null ? new RewardsData.fromJson(json?['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class RewardsData {
  Coin? coin;
  List<Transaction>? transactions;

  RewardsData({required this.coin, required this.transactions});

  factory RewardsData.fromJson(Map<String, dynamic>? json) {
    return RewardsData(
      coin: Coin.fromJson(json?['coin']),
      transactions: (json?['transactions'] as List<dynamic>)
          .map((transaction) => Transaction.fromJson(transaction))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coin': coin?.toJson(),
      'transactions': transactions?.map((transaction) => transaction.toJson()).toList(),
    };
  }
}

class Coin {
  double? balance;
  String? displayExpiresAt;
  int? expiresAt;
  String? id;
  List<String>? usage;

  Coin({
    required this.balance,
    required this.displayExpiresAt,
    required this.expiresAt,
    required this.id,
    required this.usage,
  });

  factory Coin.fromJson(Map<String, dynamic>? json) {
    return Coin(
      balance: json?['balance'],
      displayExpiresAt: json?['display_expires_at'],
      expiresAt: json?['expires_at'],
      id: json?['id'],
      usage: List<String>.from(json?['usage']??[]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'balance': balance,
      'display_expires_at': displayExpiresAt,
      'expires_at': expiresAt,
      'id': id,
      'usage': usage,
    };
  }
}

class Transaction {
  double amount;
  String date;
  String id;
  String notes;
  String status;
  String type;

  Transaction({
    required this.amount,
    required this.date,
    required this.id,
    required this.notes,
    required this.status,
    required this.type,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      amount: json['amount'],
      date: json['date'],
      id: json['id'],
      notes: json['notes'],
      status: json['status'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'date': date,
      'id': id,
      'notes': notes,
      'status': status,
      'type': type,
    };
  }
}
