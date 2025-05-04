
import 'package:bakulfresh/model/membershipHistory/membership_history_response.dart';

import '../../model/pastOrder/my_order_response.dart';

abstract class MyOrderState{}

class InitialState extends MyOrderState {}

class LoadingMyOrder extends MyOrderState {}
class ErrorMyOrder extends MyOrderState {}
class SuccessMyOrder extends MyOrderState {
  final MyOrderResponse  myOrderResponse;
  SuccessMyOrder(this.myOrderResponse);
}

class ErrorCancelMyOrder extends MyOrderState {}
class SuccessCancelMyOrder extends MyOrderState {
  SuccessCancelMyOrder();
}

class LoadingMembershipHistory extends MyOrderState {}
class ErrorMembershipHistory extends MyOrderState {}
class SuccessMembershipHistory extends MyOrderState {
  final MembershipHistoryResponse  membershipHistoryResponse;
  SuccessMembershipHistory(this.membershipHistoryResponse);
}

