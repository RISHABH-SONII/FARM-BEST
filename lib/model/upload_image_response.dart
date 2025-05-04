import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class UploadImageResponse {
  String? message;
  String? file_url;

  UploadImageResponse({this.message, this.file_url});

  UploadImageResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    file_url = json['file_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['file_url'] = this.file_url;
    return data;
  }
}