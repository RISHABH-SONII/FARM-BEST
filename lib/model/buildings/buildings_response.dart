
import 'package:json_annotation/json_annotation.dart';

part 'buildings_response.g.dart';

@JsonSerializable()
class BuildingsResponse {
  List<BuildingData>? data;

  BuildingsResponse({this.data});

  BuildingsResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <BuildingData>[];
      json['data'].forEach((v) {
        data!.add(new BuildingData.fromJson(v));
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

class BuildingData {
  String? id;
  String? name;
  String? address;

  BuildingData({this.id, this.name, this.address});

  BuildingData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['address'] = this.address;
    return data;
  }
}