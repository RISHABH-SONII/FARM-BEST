import 'package:bakulfresh/model/packages/buy_membership_response.dart';
import 'package:bakulfresh/model/packages/package_coupon_apply_request.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/repository/IMembershipRepository.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/ui/cart/cart_state.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../model/packages/new_package_response.dart';
import '../../model/packages/package_coupon_apply_response.dart';
import '../../utils/common.dart';
import '../../utils/mixpanel_controller.dart';

part 'membership_state.dart';

class MembershipCubit extends Cubit<MembershipState> {
  MembershipCubit({required this.membershipRepository, required this.productsRepository}) : super(LoadingMembership());

  final IMembershipRepository membershipRepository;
  final IProductsRepository productsRepository;

  emitInitialState() {
    emit(InitialState());
  }

  getMembership() async {
    //TODO COMMENTED THIS AS IT WAS THROWING INTERNAL SERVER ERROR

    //Common.showLoader();

   /* try {
      final data = await membershipRepository.getMembership();
      Common.hideLoader();
      if (data != null) {
        emit(SuccessMembership(packagesResponse: data));
      } else {
        emit(ErrorMembership());
      }
    }catch(e){
      print(e);
      emit(ErrorMembership());
    }*/
  }

  applyMembershipCoupon(PackageCouponApplyRequest packageCouponApplyRequest) async {
    Common.showLoader();
    try {
      final data = await membershipRepository.applyMembershipCoupon(packageCouponApplyRequest);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessMembershipApplyCoupon(packageCouponApplyResponse: data));
      } else {
        emit(ErrorMembershipApplyCoupon());
      }
    }catch(e){
      print(e);
      emit(ErrorMembershipApplyCoupon());
    }
  }

  /*buyMembership(String name, String uuid, String amount, bool walletPayment, String? promoCode) async {
    Common.showLoader();
    try {
      final data = await productsRepository.buyMembership(uuid, walletPayment, promoCode);
      Common.hideLoader();
      if (data != null) {
        MixpanelController().membership_payment(data.data?.status.toString()??"", amount, name);
        emit(SuccessBuyMembership(buyMembershipResponse: data));
      } else {
        emit(ErrorBuyMembership());
      }
    }catch(e){
      print(e);
      emit(ErrorBuyMembership());
    }
  }*/

}
