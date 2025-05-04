
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class PackagesResponse {

  PackageDataResponse? data;

  PackagesResponse({required this.data});

  factory PackagesResponse.fromJson(Map<String, dynamic> json) {
    return PackagesResponse(
      data: json['data'] != null
          ? PackageDataResponse.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }

}

@JsonSerializable()
class PackageDataResponse {
  BothPackage onekg;
  BothPackage twoFiftygm;
  BothPackage fiveHundredgm;

  PackageDataResponse({
    required this.onekg,
    required this.twoFiftygm,
    required this.fiveHundredgm,
  });

  factory PackageDataResponse.fromJson(Map<String, dynamic> json) {
    return PackageDataResponse(
      onekg: BothPackage.fromJson(json['1kg']),
      twoFiftygm: BothPackage.fromJson(json['250gm']),
      fiveHundredgm: BothPackage.fromJson(json['500gm']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '1kg': onekg.toJson(),
      '250gm': twoFiftygm.toJson(),
      '500gm': fiveHundredgm.toJson(),
    };
  }
}

class BothPackage {
  Plans monthly;
  Plans quarterly;

  BothPackage({
    required this.monthly,
    required this.quarterly,
  });

  factory BothPackage.fromJson(Map<String, dynamic> json) {
    return BothPackage(
      monthly: Plans.fromJson(json['monthly']),
      quarterly: Plans.fromJson(json['quarterly']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'monthly': monthly.toJson(),
      'quarterly': quarterly.toJson(),
    };
  }
}

/*class Package {
  double amount;
  String description;
  String id;
  String offerText;
  double originalPrice;
  bool popularTag;
  String? renewableNotes;
  String title;
  int validity;
  String warning;
  Points points;

  Package({
    required this.amount,
    required this.description,
    required this.id,
    required this.offerText,
    required this.originalPrice,
    required this.popularTag,
    this.renewableNotes,
    required this.title,
    required this.validity,
    required this.warning,
    required this.points,
  });

  factory Package.fromJson(Map<String, dynamic> json) {
    return Package(
      amount: json['amount'].toDouble(),
      description: json['description'],
      id: json['id'],
      offerText: json['offer_text'],
      originalPrice: json['original_price'].toDouble(),
      popularTag: json['popular_tag'],
      renewableNotes: json['renewable_notes'],
      title: json['title'],
      validity: json['validity'],
      warning: json['warning'],
      points: Points.fromJson(json['points']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'description': description,
      'id': id,
      'offer_text': offerText,
      'original_price': originalPrice,
      'popular_tag': popularTag,
      'renewable_notes': renewableNotes,
      'title': title,
      'validity': validity,
      'warning': warning,
      'points': points.toJson()
    };
  }
}*/

class Points {
  String? one;
  String? two;
  String? three;

  Points({
    required this.one,
    required this.two,
    required this.three,
  });

  factory Points.fromJson(Map<String?, dynamic>? json) {
    return Points(
      one: json?['1'],
      two: json?['2'],
      three: json?['3'],
    );
  }

  Map<String?, dynamic> toJson() {
    return {
      '1': one,
      '2': two,
      '3': three,
    };
  }
}
