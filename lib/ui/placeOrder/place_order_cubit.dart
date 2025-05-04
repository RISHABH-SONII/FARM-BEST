import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/ui/placeOrder/place_order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/placeOrders/place_order_request.dart';
import '../../utils/common.dart';
import '../../utils/mixpanel_controller.dart';

class PlaceOrderCubit extends Cubit<PlaceOrderState> {
  PlaceOrderCubit({required this.productsRepository})
      : super(LoadingPriceDetails()) {}

  final IProductsRepository productsRepository;

  emitInitialState(){
    emit(InitialPriceDetails());
  }

  emitInitialPaymentPage(){
    emit(InitialPaymentPage());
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

  placeOrder(bool walletPayment) async {
    Common.showLoader();
    try {
      final data = await productsRepository.placeOrder(walletPayment);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessPlaceOrder(data));
      } else {
        emit(ErrorPlaceOrder());
      }
    } catch (e) {
      print(e);
      emit(ErrorPlaceOrder());
    }
  }

  buyMembership(String name, String uuid, String amount, bool walletPayment) async {
    Common.showLoader();
    try {
      final data = await productsRepository.buyMembership(uuid, walletPayment, null);
      Common.hideLoader();
      if (data != null) {
        MixpanelController().membership_payment(data.data?.status.toString()??"", amount, name);
        emit(SuccessPlaceOrderBuyMembership(data));
      } else {
        emit(ErrorPlaceOrderBuyMembership());
      }
    }catch(e){
      print(e);
      emit(ErrorPlaceOrderBuyMembership());
    }
  }

  paymentStatus(String? paymentId, String orderId) async {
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
  }

  /*updateRazorpayOrderStatus(String orderId, String status) async {
    Common.showLoader();
    try {
      final data = await productsRepository.updateRazorpayOrderStatus(orderId, status);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessOrderUpdateStatus(data));
      } else {
        emit(ErrorOrderUpdateStatus());
      }
    }catch(e){
      print(e);
      emit(ErrorOrderUpdateStatus());
    }
  }*/




}
