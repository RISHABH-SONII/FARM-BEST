
import 'package:bakulfresh/model/buildings/address_request.dart';
import 'package:bakulfresh/model/feedback/feedback_request.dart';
import 'package:bakulfresh/model/packages/package_coupon_apply_request.dart';
import 'package:bakulfresh/model/supplyChain/promotion_request.dart';
import 'package:bakulfresh/model/supplyChain/remove_membership_from_cart_request.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/routes.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/http.dart';


import '../model/placeOrders/place_order_request.dart';
import '../model/supplyChain/add_to_cart_request.dart';
import '../model/wallet/wallet_request.dart';
import '../utils/common.dart';
import '../utils/routes.dart';
import '../utils/nav_key.dart';
import '../di/di_module.dart';
import '../utils/shared_pref.dart';
import 'api_endpoints.dart';

part 'rest_client.g.dart';

Future<bool> checkInternetConnectivity() async {
  return true;
  // var connectivityResult = await (Connectivity().checkConnectivity());
  // if (connectivityResult == ConnectivityResult.none) {
  //   Common.showToast("No internet connection");
  //   return false; // No internet connection
  // } else {
  //   return true; // Internet connection is available
  // }
}

Future<HttpResponse<dynamic>?> checkDioError(
    Future<HttpResponse<dynamic>> apiCall) async {
  try {
    checkInternetConnectivity();
    final response = await apiCall;
    return response;
  } on DioError catch (e) {
    if (e.response?.statusCode == 401) {
      Common.showToast(Constants.youHaveBeenLoggedOut);
      await getIt<SharedPref>().clearData();
      if (NavKey.navKey.currentContext != null) {
        /*Navigator.of(NavKey.navKey.currentContext!)
            .pushReplacementNamed(Routes.landingScreen);*/
        Navigator.pushNamedAndRemoveUntil(NavKey.navKey.currentContext!, Routes.landingScreen, (route) => false);

      }
      return null;
    }

    if (e.response?.data != null) {
      if (e.response?.data?['message'] is List<dynamic>) {
        print('data.length ${e.response?.data.length}');
      } else {
        Common.showToast(e.response?.data?['errors']['detail'] ?? '');
      }
    }
    return null;
  }
}

@RestApi()
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  @POST(ApiEndPoints.REGISTER)
  Future<HttpResponse<dynamic>> register(
      @Body() Map<String, dynamic> json);

  @POST(ApiEndPoints.VERIFY_OTP)
  Future<HttpResponse<dynamic>> verifyOtp(
      @Body() Map<String, dynamic> json);

  @POST(ApiEndPoints.RESEND_OTP)
  Future<HttpResponse<dynamic>> resendOtp(
      @Body() Map<String, dynamic> json);

  @GET(ApiEndPoints.TERMS)
  Future<HttpResponse<dynamic>> getTerms();

  @GET(ApiEndPoints.PRIVACY)
  Future<HttpResponse<dynamic>> getPrivacy();

  @GET(ApiEndPoints.PRODUCTS_DAILY)
  Future<HttpResponse<dynamic>> productsDaily(
      @Header(Constants.Authorization) String token,
      @Path("type") String type);

  @GET(ApiEndPoints.CATEGORIES_AND_PRODUCTS)
  Future<HttpResponse<dynamic>> getCategoriesAndProducts(
      @Header(Constants.Authorization) String token);

  @GET(ApiEndPoints.HOME)
  Future<HttpResponse<dynamic>> home(
      @Header(Constants.Authorization) String token);

  @GET(ApiEndPoints.FAQS)
  Future<HttpResponse<dynamic>> getFaq(
      @Header(Constants.Authorization) String token);

  @GET(ApiEndPoints.LIST_BUILDINGS)
  Future<HttpResponse<dynamic>> listBuilding(
      @Header(Constants.Authorization) String token,
      );

  @GET(ApiEndPoints.LIST_AREAS)
  Future<HttpResponse<dynamic>> areasList(
      @Header(Constants.Authorization) String token,
      );

  @POST(ApiEndPoints.CREATE_ADDRESS)
  Future<HttpResponse<dynamic>> createAddress(
      @Header(Constants.Authorization) String token,
      @Body() AddressRequest addressRequest );

  @GET(ApiEndPoints.MEMBERSHIP)
  Future<HttpResponse<dynamic>> getMembership(
      @Header(Constants.Authorization) String token);

  @POST(ApiEndPoints.BUY_SUBSCRIPTION)
  Future<HttpResponse<dynamic>> buySubscription(
      @Header(Constants.Authorization) String token,
      @Path('uuid') String uuid,
      @Query("wallet_payment") bool walletPayment,
      @Query("promo_code") String? promoCode,
      );

  @POST(ApiEndPoints.ADD_TO_CART)
  Future<HttpResponse<dynamic>> addToCart(
      @Header(Constants.Authorization) String token,
      @Body() AddToCartRequest addToCartRequest );

  @GET(ApiEndPoints.REWARDS)
  Future<HttpResponse<dynamic>> rewards(
      @Header(Constants.Authorization) String token);

  @DELETE(ApiEndPoints.REMOVE_FROM_CART)
  Future<HttpResponse<dynamic>> removeFromCart(
      @Header(Constants.Authorization) String token,
      @Body() AddToCartRequest addToCartRequest );

  @DELETE(ApiEndPoints.REMOVE_FROM_CART)
  Future<HttpResponse<dynamic>> removeMembershipFromCart(
      @Header(Constants.Authorization) String token,
      @Body() RemoveMembershipCartRequest removeMembershipCartRequest );

  @GET(ApiEndPoints.LIST_CART)
  Future<HttpResponse<dynamic>> getCartList(
      @Header(Constants.Authorization) String token);

  @GET(ApiEndPoints.CATEGORIES_AND_PRODUCTS)
  Future<HttpResponse<dynamic>> searchCategories(
      @Header(Constants.Authorization) String token,
      @Query("q") String? query
      );

  @GET(ApiEndPoints.CHECKOUT_PRODUCTS)
  Future<HttpResponse<dynamic>> getCheckoutProducts(
      @Header(Constants.Authorization) String token,
      );

  @GET(ApiEndPoints.PRICE_DETAIL)
  Future<HttpResponse<dynamic>> getPriceDetail(
      @Header(Constants.Authorization) String token,
      @Query("membership_plan_id") String? membershipPlanId,
      @Query("only_membership") bool onlyMembership,
      @Query("wallet_payment") bool walletPayment
      );

  @POST(ApiEndPoints.PLACE_ORDER)
  Future<HttpResponse<dynamic>> placeOrder(
      @Header(Constants.Authorization) String token,
      @Query("wallet_payment") bool walletPayment
      );

  @GET(ApiEndPoints.GET_WALLET)
  Future<HttpResponse<dynamic>> getWallet(
      @Header(Constants.Authorization) String token);

  @GET(ApiEndPoints.GET_ORDER)
  Future<HttpResponse<dynamic>> getMyOrder(
      @Header(Constants.Authorization) String token);

  @PATCH(ApiEndPoints.CANCEL_ORDER)
  Future<HttpResponse<dynamic>> cancelMyOrder(
      @Header(Constants.Authorization) String token,
      @Path("uuid") String uuid
      );

  @POST(ApiEndPoints.APPLY_PROMOTIONS)
  Future<HttpResponse<dynamic>> applyPromotions(
      @Header(Constants.Authorization) String token,
      @Body() PromotionRequest promotionRequest
      );

  @DELETE(ApiEndPoints.REMOVE_PROMOTIONS)
  Future<HttpResponse<dynamic>> removePromotions(
      @Header(Constants.Authorization) String token,
      @Body() PromotionRequest promotionRequest
      );

  /*@GET(ApiEndPoints.PAYMENT_STATUS)
  Future<HttpResponse<dynamic>> paymentStatus(
      @Header(Constants.Authorization) String token,
      @Path("paymentId") String type
      );*/

  @POST(ApiEndPoints.WALLET_DEPOSIT)
  Future<HttpResponse<dynamic>> walletDeposit(
      @Header(Constants.Authorization) String token,
      @Body() WalletRequest walletRequest
      );

  @POST(ApiEndPoints.FEEDBACK)
  Future<HttpResponse<dynamic>> feedback(
      @Header(Constants.Authorization) String token,
      @Body() FeedbackRequest feedbackRequest
      );

  @POST(ApiEndPoints.MEMBERSHIP_COPOUN_APPLY)
  Future<HttpResponse<dynamic>> applyMembershipCopoun(
      @Header(Constants.Authorization) String token,
      @Body() PackageCouponApplyRequest packageCouponApplyRequest
      );

  @GET(ApiEndPoints.MEMBERSHIP_HISTORY_API)
  Future<HttpResponse<dynamic>> getMembershipHistory(
      @Header(Constants.Authorization) String token,
      );

  @PATCH(ApiEndPoints.RAZORPAY_PAYMENT_STATUS)
  Future<HttpResponse<dynamic>> razorpayPaymentStatus(
      @Header(Constants.Authorization) String token,
      @Query("payment_id") String? payment_id,
      @Query("order_id") String order_id,
      );

  @PATCH(ApiEndPoints.RAZORPAY_UPDATE_PAYMENT_STATUS)
  Future<HttpResponse<dynamic>> updatePaymentStatus(
      @Header(Constants.Authorization) String token,
      );

  /*@PATCH(ApiEndPoints.UPDATE_RAZORPAY_ORDER_STATUS)
  Future<HttpResponse<dynamic>> updateRazorpayOrderStatus(
      @Header(Constants.Authorization) String token,
      @Query("order_id") String order_id,
      @Query("status") String status
      );*/

}