
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class RemoveMembershipCartRequest {
  bool? membershipPlan;

  RemoveMembershipCartRequest({this.membershipPlan});

  RemoveMembershipCartRequest.fromJson(Map<String, dynamic> json) {
    membershipPlan = json['membership_plan'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['membership_plan'] = this.membershipPlan;
    return data;
  }
}