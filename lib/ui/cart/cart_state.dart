import 'package:bakulfresh/model/supplyChain/cart_list_response.dart';

import '../../model/home/home_response.dart';
import '../../model/packages/buy_membership_response.dart';
import '../../model/packages/package_coupon_apply_response.dart';
import '../../model/placeOrders/place_order_response.dart';
import '../../model/supplyChain/add_to_cart_response.dart';
import '../../model/supplyChain/price_detail_response.dart';
import '../../model/supplyChain/remove_from_cart_response.dart';

abstract class CartState{}

class InitialState extends CartState {}

class LoadingCartFCart extends CartState {}
class ErrorCartFCart extends CartState {}
class SuccessCartListFCart extends CartState {
  final CartListResponse  cartListResponse;
  SuccessCartListFCart(this.cartListResponse);
}


class ErrorAddFCart extends CartState {}
class SuccessAddFCart extends CartState {
  final AddToCartResponse addToCartResponse;
  SuccessAddFCart({required this.addToCartResponse});
}


class ErrorRemoveFCart extends CartState {}
class SuccessRemoveFCart extends CartState {
  final RemoveFromCartResponse removeFromCartResponse;
  SuccessRemoveFCart({required this.removeFromCartResponse});
}


class ErrorRemoveMembershipFCart extends CartState {}
class SuccessRemoveMembershipFCart extends CartState {
  final RemoveFromCartResponse removeFromCartResponse;
  SuccessRemoveMembershipFCart({required this.removeFromCartResponse});
}


class ErrorPlaceOrder extends CartState {}
class SuccessPlaceOrder extends CartState {
  final PlaceOrderResponse placeOrderResponse;
  SuccessPlaceOrder({required this.placeOrderResponse});
}

class ErrorApplyPromotion extends CartState {}
class SuccessApplyPromotion extends CartState {
  final PackageCouponApplyResponse packageCouponApplyResponse;
  SuccessApplyPromotion({required this.packageCouponApplyResponse});
}


class LoadingPriceDetails extends CartState {}
class ErrorPriceDetails extends CartState {}
class SuccessPriceDetails extends CartState {
  final PriceDetailResponse  priceDetailResponse;
  SuccessPriceDetails(this.priceDetailResponse);
}

class ErrorPlaceOrderBuyMembership extends CartState {}
class SuccessPlaceOrderBuyMembership extends CartState {
  final BuyMembershipResponse buyMembershipResponse;
  SuccessPlaceOrderBuyMembership(this.buyMembershipResponse);
}

class ErrorPaymentStatus extends CartState {}
class SuccessPaymentStatus extends CartState {
  final String message;
  SuccessPaymentStatus(this.message);
}

