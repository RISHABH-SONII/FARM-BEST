// To parse this JSON data, do
//
//     final getAreasResponse = getAreasResponseFromJson(jsonString);

import 'dart:convert';

GetAreasResponse getAreasResponseFromJson(String str) => GetAreasResponse.fromJson(json.decode(str));

String getAreasResponseToJson(GetAreasResponse data) => json.encode(data.toJson());

class GetAreasResponse {
  List<AreaData> data;

  GetAreasResponse({
    required this.data,
  });

  factory GetAreasResponse.fromJson(Map<String, dynamic> json) => GetAreasResponse(
    data: List<AreaData>.from(json["data"].map((x) => AreaData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class AreaData {
  String id;
  String name;

  AreaData({
    required this.id,
    required this.name,
  });

  factory AreaData.fromJson(Map<String, dynamic> json) => AreaData(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}
