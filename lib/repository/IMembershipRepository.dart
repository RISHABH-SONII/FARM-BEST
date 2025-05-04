
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/model/login/verifyOtp_response.dart';
import 'package:bakulfresh/model/login/register_response.dart';
import 'package:bakulfresh/model/packages/buy_membership_response.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/utils/constants.dart';

import '../di/di_module.dart';
import '../model/packages/new_package_response.dart';
import '../model/packages/package_coupon_apply_request.dart';
import '../model/packages/package_coupon_apply_response.dart';
import '../network/rest_client.dart';
import '../utils/shared_pref.dart';

abstract class IMembershipRepository {
  Future<PackagesResponse?> getMembership();
  Future<PackageCouponApplyResponse?> applyMembershipCoupon(PackageCouponApplyRequest p);
}

class MembershipRepository extends IMembershipRepository {
  final RestClient restClient;

  MembershipRepository({required this.restClient});

  @override
  Future<PackagesResponse?> getMembership() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getMembership(bearerToken));
    if (response?.data != null) {
      PackagesResponse x = PackagesResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<PackageCouponApplyResponse?> applyMembershipCoupon(PackageCouponApplyRequest p) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.applyMembershipCopoun(bearerToken, p));
    if (response?.data != null) {
      PackageCouponApplyResponse x = PackageCouponApplyResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }



}