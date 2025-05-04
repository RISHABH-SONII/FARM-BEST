
import 'package:bakulfresh/model/help/help_response.dart';
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/model/home/rewards_response.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:flutter/material.dart';

import '../di/di_module.dart';
import '../model/feedback/feedback_request.dart';
import '../model/paymentStatus/payment_status_response.dart';
import '../model/supplyChain/add_to_cart_request.dart';
import '../model/supplyChain/add_to_cart_response.dart';
import '../network/rest_client.dart';
import '../utils/shared_pref.dart';

abstract class IHomeRepository {
  Future<HomeResponse?> getHome();
  Future<HelpResponse?> getFaq();
  Future<PaymentStatusResponse?> updatePaymentStatus(String? paymentId, String? orderId);
  Future<String?> feedback(FeedbackRequest feedbackRequest);
  Future<AddToCartResponse?> addToCart(AddToCartRequest addToCartRequest);
}

class HomeRepository extends IHomeRepository {
  final RestClient restClient;

  HomeRepository({required this.restClient});

  @override
  Future<HomeResponse?> getHome() async {
    String? token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken;
    if (token == null || token.isEmpty) {
      debugPrint("❌ No token found! Cannot call home API.");
      throw Exception('Invalid or missing token');
    }
    String bearerToken = "${Constants.Bearer} $token";
    debugPrint("bearer-token-->$bearerToken");
    try {
      final response = await checkDioError(restClient.home(bearerToken));
      if (response?.data != null) {
        debugPrint("Raw home response: ${response!.data}");
        HomeResponse x = HomeResponse.fromJson(response.data);
        return x;
      }
    } catch (e, stackTrace) {
      debugPrint("Error parsing home response: $e");
      debugPrint("Stack trace: $stackTrace");
      rethrow;
    }
    // final response = await checkDioError(restClient.home(bearerToken));
    // if (response?.data != null) {
    //   HomeResponse x = HomeResponse.fromJson(response!.data);
    //   return x;
    // }
    // return null;
  }

  @override
  Future<HelpResponse?> getFaq() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getFaq(bearerToken));
    if (response?.data != null) {
      HelpResponse x = HelpResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<PaymentStatusResponse?> updatePaymentStatus(String? paymentId, String? orderId) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.updatePaymentStatus(bearerToken));
    if (response?.data != null) {
      PaymentStatusResponse x = PaymentStatusResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<String?> feedback(FeedbackRequest feedbackRequest) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.feedback(bearerToken, feedbackRequest));
    if (response?.data != null) {
      //PaymentStatusResponse x = PaymentStatusResponse.fromJson(response!.data);
      return "xx";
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

}