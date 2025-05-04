
import 'package:json_annotation/json_annotation.dart';

import '../home/home_response.dart';

@JsonSerializable()
class AddressResponse {
  Address? data;

  AddressResponse({this.data});

  AddressResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Address.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

/*
class AddressData {
  String? block;
  Building? building;
  String? flatNumber;
  String? id;
  String? name;

  AddressData({this.block, this.building, this.flatNumber, this.id, this.name});

  AddressData.fromJson(Map<String, dynamic> json) {
    block = json['block'];
    building = json['building'] != null
        ? new Building.fromJson(json['building'])
        : null;
    flatNumber = json['flat_number'];
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['block'] = this.block;
    if (this.building != null) {
      data['building'] = this.building!.toJson();
    }
    data['flat_number'] = this.flatNumber;
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}

class Building {
  String? name;

  Building({this.name});

  Building.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    return data;
  }
}*/
