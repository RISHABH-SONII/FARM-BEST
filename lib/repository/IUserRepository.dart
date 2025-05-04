
import 'dart:developer';

import 'package:bakulfresh/model/login/resendOtp_response.dart';
import 'package:bakulfresh/model/login/verifyOtp_response.dart';
import 'package:bakulfresh/model/login/register_response.dart';
import 'package:bakulfresh/model/terms/terms_cond_response.dart';
import 'package:json_annotation/json_annotation.dart';

import '../network/rest_client.dart';

abstract class IUserRepository {
  Future<RegisterResponse?> register({required String number, String? referral, Map<String, String>? device_info, String? fcm_id});
  Future<VerifyOtpResponse?> verifyOtp({required String number, String? otp});
  Future<ResendOtpResponse?> resendOtp({required String number});
  Future<TermsAndCondResponse?> getTerms();
  Future<TermsAndCondResponse?> getPrivacy();
}

class UserRepository extends IUserRepository {
  final RestClient restClient;

  UserRepository({required this.restClient});

  @override
  Future<RegisterResponse?> register({required String number,
    String? referral, Map<String, String>? device_info, String? fcm_id}) async {
    final response = await checkDioError(restClient.register({
      'country_code': "+91",
      'mobile_number': number,
      'referred_by': referral,
      'device_info': device_info,
      'fcm_id': fcm_id,
    }));
    if (response?.data != null) {
      RegisterResponse x = RegisterResponse.fromJson(response!.data["data"]);
      return RegisterResponse(
        mobileNumber: number,
        message: x.message
      );
    }
    return null;
  }

  @override
  Future<VerifyOtpResponse?> verifyOtp({required String number, String? otp}) async {
    final response = await checkDioError(restClient.verifyOtp({
      'country_code': "+91",
      'mobile_number': number,
      'otp': otp,
      'type': "login",
    }));
    log("response?.data  response?.data  ${response?.data}");
    if (response?.data != null) {
      return VerifyOtpResponse.fromJson(response!.data);
    }
    return null;
  }

  @override
  Future<ResendOtpResponse?> resendOtp({required String number}) async {
    final response = await checkDioError(restClient.resendOtp({
      'country_code': "+91",
      'mobile_number': number,
      'type': "login",
    }));
    if (response?.data != null) {
      return ResendOtpResponse.fromJson(response!.data);
    }
    return null;
  }


  @override
  Future<TermsAndCondResponse?> getTerms() async {
    final response = await checkDioError(restClient.getTerms());
    if (response?.data != null) {
      return TermsAndCondResponse.fromJson(response!.data);
    }
    return null;
  }

  @override
  Future<TermsAndCondResponse?> getPrivacy() async {
    final response = await checkDioError(restClient.getPrivacy());
    if (response?.data != null) {
      return TermsAndCondResponse.fromJson(response!.data);
    }
    return null;
  }

}