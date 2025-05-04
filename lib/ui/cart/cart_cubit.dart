
import 'dart:developer';

import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/placeOrders/place_order_request.dart';
import '../../model/supplyChain/promotion_request.dart';
import '../../model/supplyChain/remove_membership_from_cart_request.dart';
import '../../utils/common.dart';
import '../../utils/mixpanel_controller.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit({required this.productsRepository})
      : super(LoadingCartFCart()) {}

  final IProductsRepository productsRepository;
  String applyPromoCodeResp="";

  emitInitialState(){
    emit(InitialState());
  }

  addToCart(AddToCartRequest addToCartRequest) async {
    Common.showLoader();
    try {
      final data = await productsRepository.addToCart(addToCartRequest);
      //Common.hideLoader();
      if (data != null) {
        emit(SuccessAddFCart(addToCartResponse: data));
      } else {
        emit(ErrorAddFCart());
      }
    } catch (e) {
      print(e);
      emit(ErrorAddFCart());
    }
  }

  removeFromCart(AddToCartRequest addToCartRequest) async {
    Common.showLoader();
    try {
      final data = await productsRepository.removeFromCart(addToCartRequest);
      //Common.hideLoader();
      if (data != null) {
        emit(SuccessRemoveFCart(removeFromCartResponse: data));
      } else {
        emit(ErrorRemoveFCart());
      }
    } catch (e) {
      print(e);
      emit(ErrorRemoveFCart());
    }
  }

  removeMembershipFromCart(RemoveMembershipCartRequest remove) async {
    Common.showLoader();
    try {
      final data = await productsRepository.removeMembershipFromCart(remove);
      //Common.hideLoader();
      if (data != null) {
        emit(SuccessRemoveMembershipFCart(removeFromCartResponse: data));
      } else {
        emit(ErrorRemoveMembershipFCart());
      }
    } catch (e) {
      print(e);
      emit(ErrorRemoveMembershipFCart());
    }
  }

  getCartList() async {
    Common.showLoader();
    try {
      final data = await productsRepository.getCartList();
      //Common.hideLoader();
      if (data != null) {
        emit(SuccessCartListFCart(data));
      } else {
        emit(ErrorCartFCart());
      }
    } catch (e) {
      print(e);
      emit(ErrorCartFCart());
    }
  }

  placeOrder(bool walletPayment) async {
    Common.showLoader();
    try {
      final data = await productsRepository.placeOrder(walletPayment);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessPlaceOrder(placeOrderResponse: data));
      } else {
        emit(ErrorPlaceOrder());
      }
    } catch (e) {
      print(e);
      emit(ErrorPlaceOrder());
    }
  }

  applyPromotion(PromotionRequest promotionRequest) async {
    Common.showLoader();
    try {
      log("PROMOTIONS ${promotionRequest.toJson()}");
      final data = await productsRepository.applyPromotion(promotionRequest);
      //Common.hideLoader();
      if (data != null) {
        applyPromoCodeResp=data.message??"";
        emit(SuccessApplyPromotion(packageCouponApplyResponse: data));
      } else {
        applyPromoCodeResp="";
        emit(ErrorApplyPromotion());
      }
    } catch (e) {
      applyPromoCodeResp="";
      print(e);
      emit(ErrorApplyPromotion());
    }
  }

  removePromotion(PromotionRequest promotionRequest) async {
    Common.showLoader();
    try {
      final data = await productsRepository.removePromotion(promotionRequest);
      //Common.hideLoader();
      if (data != null) {
        emit(SuccessApplyPromotion(packageCouponApplyResponse: data));
      } else {
        emit(ErrorApplyPromotion());
      }
    } catch (e) {
      print(e);
      emit(ErrorApplyPromotion());
    }
  }



  getPriceDetails(String? membershipPlanId, bool onlyMembership, bool walletPayment) async {
    Common.showLoader();
    try {
      final data = await productsRepository.getPriceDetails(membershipPlanId, onlyMembership, walletPayment);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessPriceDetails(data));
      } else {
        emit(ErrorPriceDetails());
      }
    } catch (e) {
      print(e);
      emit(ErrorPriceDetails());
    }
  }

  /*paymentStatus(String paymentId, String orderId) async {
    Common.showLoader();
    try {
      final data = await productsRepository.paymentStatus(paymentId, orderId);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessPaymentStatus(data));
      } else {
        emit(ErrorPaymentStatus());
      }
    }catch(e){
      print(e);
      emit(ErrorPaymentStatus());
    }
  }*/
}
