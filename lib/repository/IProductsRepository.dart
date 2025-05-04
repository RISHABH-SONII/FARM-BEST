import 'package:bakulfresh/model/checkoutProducts/checkout_products_response.dart';
import 'package:bakulfresh/model/membershipHistory/membership_history_response.dart';
import 'package:bakulfresh/model/pastOrder/my_order_response.dart';
import 'package:bakulfresh/model/placeOrders/place_order_response.dart';
import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/model/supplyChain/price_detail_response.dart';
import 'package:bakulfresh/model/supplyChain/promotion_request.dart';
import 'package:bakulfresh/model/supplyChain/remove_from_cart_response.dart';
import 'package:bakulfresh/model/supplyChain/remove_membership_from_cart_request.dart';
import 'package:bakulfresh/ui/pastOrders/my_order_state.dart';
import 'package:bakulfresh/utils/constants.dart';

import '../di/di_module.dart';
import '../model/categoriesAndProducts/categories_and_products_response.dart';
import '../model/packages/buy_membership_response.dart';
import '../model/packages/package_coupon_apply_response.dart';
import '../model/paymentStatus/payment_status_response.dart';
import '../model/placeOrders/place_order_request.dart';
import '../model/products/product_response.dart';
import '../model/supplyChain/add_to_cart_response.dart';
import '../model/supplyChain/cart_list_response.dart';
import '../network/rest_client.dart';
import '../utils/shared_pref.dart';

abstract class IProductsRepository {
  Future<ProductsResponse?> getProducts(String type);
  Future<CategoriesAndProducts?> getCategoriesAndProducts();
  Future<CategoriesAndProducts?> searchCategories(String? query);
  Future<AddToCartResponse?> addToCart(AddToCartRequest addToCartRequest);
  Future<RemoveFromCartResponse?> removeFromCart(AddToCartRequest addToCartRequest);
  Future<RemoveFromCartResponse?> removeMembershipFromCart(RemoveMembershipCartRequest removeMembershipCartRequest);
  Future<CartListResponse?> getCartList();
  Future<PriceDetailResponse?> getPriceDetails(String? membershipPlanId, bool onlyMembership, bool walletPayment);
  Future<PlaceOrderResponse?> placeOrder(bool walletPayment);
  Future<BuyMembershipResponse?> buyMembership(String uuid, bool walletPayment, String? promoCode);
  Future<MyOrderResponse?> getMyOrder();
  Future<MembershipHistoryResponse?> getMembershipHistory();
  Future<SuccessCancelMyOrder?> cancelMyOrder(String uuid);
  Future<PackageCouponApplyResponse?> applyPromotion(PromotionRequest promotionRequest);
  Future<PackageCouponApplyResponse?> removePromotion(PromotionRequest promotionRequest);
  Future<PaymentStatusResponse?> paymentStatus(String? paymentId, String orderId);
  //Future<String> updateRazorpayOrderStatus(String orderId, String status);
  Future<CheckoutProductResponse?> getCheckoutProducts();
}

class ProductsRepository extends IProductsRepository {
  final RestClient restClient;

  ProductsRepository({required this.restClient});

  @override
  Future<ProductsResponse?> getProducts(String type) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.productsDaily(bearerToken, type));
    if (response?.data != null) {
      ProductsResponse x = ProductsResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<CategoriesAndProducts?> getCategoriesAndProducts() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getCategoriesAndProducts(bearerToken));
    if (response?.data != null) {
      CategoriesAndProducts x = CategoriesAndProducts.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<AddToCartResponse?> addToCart(AddToCartRequest addToCartRequest) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.addToCart(bearerToken, addToCartRequest));
    if (response?.data != null) {
      AddToCartResponse x = AddToCartResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<RemoveFromCartResponse?> removeFromCart(AddToCartRequest addToCartRequest) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.removeFromCart(bearerToken, addToCartRequest));
    if (response?.data != null) {
      RemoveFromCartResponse x = RemoveFromCartResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<RemoveFromCartResponse?> removeMembershipFromCart(RemoveMembershipCartRequest remove) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.removeMembershipFromCart(bearerToken, remove));
    if (response?.data != null) {
      RemoveFromCartResponse x = RemoveFromCartResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<CartListResponse?> getCartList() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getCartList(bearerToken));
    if (response?.data != null) {
      CartListResponse x = CartListResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }


  @override
  Future<PriceDetailResponse?> getPriceDetails(
      String? membershipPlanId,
      bool onlyMembership,
      bool walletPayment) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(
        restClient.getPriceDetail(
            bearerToken,
            membershipPlanId,
            onlyMembership,
            walletPayment
        ),
    );
    if (response?.data != null) {
      PriceDetailResponse x = PriceDetailResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<PlaceOrderResponse?> placeOrder(bool walletPayment) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.placeOrder(bearerToken, walletPayment));
    if (response?.data != null) {
      PlaceOrderResponse x = PlaceOrderResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }


  @override
  Future<BuyMembershipResponse?> buyMembership(String uuid, bool walletPayment, String? promoCode) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.buySubscription(bearerToken, uuid, walletPayment, promoCode));
    if (response?.data != null) {
      BuyMembershipResponse x = BuyMembershipResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<MyOrderResponse?> getMyOrder() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getMyOrder(bearerToken));
    if (response?.data != null) {
      MyOrderResponse x = MyOrderResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<SuccessCancelMyOrder?> cancelMyOrder(String uuid) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.cancelMyOrder(bearerToken, uuid));
    if (response?.data != null) {
      return SuccessCancelMyOrder();
    }
    return null;
  }

  @override
  Future<PackageCouponApplyResponse?> applyPromotion(PromotionRequest promotionRequest) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.applyPromotions(bearerToken, promotionRequest));
    if (response?.data != null) {
      PackageCouponApplyResponse x = PackageCouponApplyResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<PackageCouponApplyResponse?> removePromotion(PromotionRequest promotionRequest) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.removePromotions(bearerToken, promotionRequest));
    if (response?.data != null) {
      PackageCouponApplyResponse x = PackageCouponApplyResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<PaymentStatusResponse?> paymentStatus(String? paymentId, String orderId) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.razorpayPaymentStatus(bearerToken, paymentId, orderId));
    if (response?.data != null) {
      PaymentStatusResponse x = PaymentStatusResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  /*@override
  Future<String> updateRazorpayOrderStatus(String orderId, String status) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.updateRazorpayOrderStatus(bearerToken, orderId, status));
    if (response?.data != null) {
      return "";
    }
    return "null";
  }*/

  @override
  Future<MembershipHistoryResponse?> getMembershipHistory() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getMembershipHistory(bearerToken));
    if (response?.data != null) {
      MembershipHistoryResponse x = MembershipHistoryResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<CategoriesAndProducts?> searchCategories(String? query) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.searchCategories(bearerToken, query));
    if (response?.data != null) {
      CategoriesAndProducts x = CategoriesAndProducts.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<CheckoutProductResponse?> getCheckoutProducts() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getCheckoutProducts(bearerToken));
    if (response?.data != null) {
      CheckoutProductResponse x = CheckoutProductResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }


}