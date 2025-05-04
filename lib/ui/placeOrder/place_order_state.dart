import 'package:bakulfresh/model/supplyChain/cart_list_response.dart';
import 'package:bakulfresh/model/supplyChain/price_detail_response.dart';

import '../../model/home/home_response.dart';
import '../../model/packages/buy_membership_response.dart';
import '../../model/paymentStatus/payment_status_response.dart';
import '../../model/placeOrders/place_order_response.dart';
import '../../model/supplyChain/add_to_cart_response.dart';
import '../../model/supplyChain/remove_from_cart_response.dart';

abstract class PlaceOrderState{}

class InitialPriceDetails extends PlaceOrderState {}
class InitialPaymentPage extends PlaceOrderState {}

class LoadingPriceDetails extends PlaceOrderState {}
class ErrorPriceDetails extends PlaceOrderState {}
class SuccessPriceDetails extends PlaceOrderState {
  final PriceDetailResponse  priceDetailResponse;
  SuccessPriceDetails(this.priceDetailResponse);
}

class ErrorPlaceOrder extends PlaceOrderState {}
class SuccessPlaceOrder extends PlaceOrderState {
  final PlaceOrderResponse  placeOrderResponse;
  SuccessPlaceOrder(this.placeOrderResponse);
}

class ErrorPlaceOrderBuyMembership extends PlaceOrderState {}
class SuccessPlaceOrderBuyMembership extends PlaceOrderState {
  final BuyMembershipResponse buyMembershipResponse;
  SuccessPlaceOrderBuyMembership(this.buyMembershipResponse);
}

class ErrorPaymentStatus extends PlaceOrderState {}
class SuccessPaymentStatus extends PlaceOrderState {
  final PaymentStatusResponse paymentStatusResponse;
  SuccessPaymentStatus(this.paymentStatusResponse);
}

/*class ErrorOrderUpdateStatus extends PlaceOrderState {}
class SuccessOrderUpdateStatus extends PlaceOrderState {
  final String message;
  SuccessOrderUpdateStatus(this.message);
}*/

