import 'package:bakulfresh/model/home/rewards_response.dart';

import '../../model/home/home_response.dart';
import '../../model/paymentStatus/payment_status_response.dart';
import '../../model/supplyChain/add_to_cart_response.dart';

abstract class HomeState{}

class LoadingHome extends HomeState {}
class InitialHome extends HomeState {}

class SuccessHome extends HomeState {
  final HomeResponse homeResponse;
  SuccessHome(this.homeResponse);
}

class ErrorHome extends HomeState {}


class ErrorPaymentStatus extends HomeState {}
class SuccessPaymentStatus extends HomeState {
  final PaymentStatusResponse paymentStatusResponse;
  SuccessPaymentStatus(this.paymentStatusResponse);
}

class ErrorAddFHome extends HomeState {}
class SuccessAddFHome extends HomeState {
  final AddToCartResponse addToCartResponse;
  SuccessAddFHome({required this.addToCartResponse});
}
