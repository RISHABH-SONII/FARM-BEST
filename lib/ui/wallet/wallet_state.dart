
import 'package:bakulfresh/model/wallet/wallet_response.dart';

import '../../model/home/rewards_response.dart';
import '../../model/placeOrders/place_order_response.dart';

abstract class WalletState{}

class InitialStatex extends WalletState {}

class LoadingWallet extends WalletState {}
class ErrorWallet extends WalletState {}
class SuccessWallet extends WalletState {
  final WalletResponse  walletResponse;
  SuccessWallet(this.walletResponse);
}

class ErrorWalletDeposit extends WalletState {}
class SuccessWalletDeposit extends WalletState {
  final PlaceOrderResponse  placeOrderResponse;
  SuccessWalletDeposit(this.placeOrderResponse);
}

class ErrorReward extends WalletState {}
class SuccessReward extends WalletState {
  final RewardsResponse rewardsResponse;
  SuccessReward({required this.rewardsResponse});
}