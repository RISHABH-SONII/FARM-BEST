import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/model/wallet/wallet_request.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/repository/IWalletRepository.dart';
import 'package:bakulfresh/ui/pastOrders/my_order_state.dart';
import 'package:bakulfresh/ui/wallet/wallet_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/placeOrders/place_order_request.dart';
import '../../utils/common.dart';
import '../../utils/mixpanel_controller.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit({required this.walletRepository})
      : super(InitialStatex()) {}

  final IWalletRepository walletRepository;

  emitInitial(){
    emit(InitialStatex());
  }

  getWallet() async {
    Common.showLoader();
    try {
      final data = await walletRepository.getWallet();
      Common.hideLoader();
      if (data != null) {
        MixpanelController().wallet_clicked(data.data?.wallet?.balance.toString()??"");
        emit(SuccessWallet(data));
      } else {
        emit(ErrorWallet());
      }
    } catch (e) {
      print(e);
      emit(ErrorWallet());
    }
  }

  walletDeposit(String amount) async {
    Common.showLoader();
    try {
      final data = await walletRepository.walletDeposit(WalletRequest(amount: int.parse(amount)));
      Common.hideLoader();
      if (data != null) {
        emit(SuccessWalletDeposit(data));
      } else {
        emit(ErrorWalletDeposit());
      }
    } catch (e) {
      print(e);
      emit(ErrorWalletDeposit());
    }
  }


  getRewards() async {
    Common.showLoader();
    try {
      final homeData = await walletRepository.getRewards();
      Common.hideLoader();
      if (homeData != null) {
        emit(SuccessReward(rewardsResponse: homeData));
      } else {
        emit(ErrorReward());
      }
    }catch(e){
      print(e);
      emit(ErrorReward());
    }
  }

}
