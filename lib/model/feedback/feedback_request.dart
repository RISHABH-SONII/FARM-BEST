
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class FeedbackRequest {
  List<String>? order_ids;
  String? feedback;

  FeedbackRequest({this.order_ids, this.feedback});

  FeedbackRequest.fromJson(Map<String, dynamic> json) {
    order_ids = json['order_ids'];
    feedback = json['feedback'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_ids'] = this.order_ids;
    data['feedback'] = this.feedback;
    return data;
  }
}