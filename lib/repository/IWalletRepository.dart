
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/model/login/verifyOtp_response.dart';
import 'package:bakulfresh/model/login/register_response.dart';
import 'package:bakulfresh/model/packages/buy_membership_response.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/model/wallet/wallet_request.dart';
import 'package:bakulfresh/model/wallet/wallet_response.dart';
import 'package:bakulfresh/utils/constants.dart';

import '../di/di_module.dart';
import '../model/home/rewards_response.dart';
import '../model/placeOrders/place_order_response.dart';
import '../network/rest_client.dart';
import '../utils/shared_pref.dart';

abstract class IWalletRepository {
  Future<WalletResponse?> getWallet();
  Future<PlaceOrderResponse?> walletDeposit(WalletRequest walletRequest);
  Future<RewardsResponse?> getRewards();
}

class WalletRepository extends IWalletRepository {
  final RestClient restClient;

  WalletRepository({required this.restClient});

  @override
  Future<WalletResponse?> getWallet() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.getWallet(bearerToken));
    if (response?.data != null) {
      WalletResponse x = WalletResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<PlaceOrderResponse?> walletDeposit(WalletRequest walletRequest) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.walletDeposit(bearerToken, walletRequest));
    if (response?.data != null) {
      PlaceOrderResponse x = PlaceOrderResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<RewardsResponse?> getRewards() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.rewards(bearerToken));
    if (response?.data != null) {
      RewardsResponse x = RewardsResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }


}