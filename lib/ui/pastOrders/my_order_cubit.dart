import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/ui/pastOrders/my_order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/placeOrders/place_order_request.dart';
import '../../utils/common.dart';

class MyOrderCubit extends Cubit<MyOrderState> {
  MyOrderCubit({required this.productsRepository})
      : super(LoadingMyOrder()) {}

  final IProductsRepository productsRepository;

  emitInitial(){
    emit(InitialState());
  }

  getMembershipHistory() async {
    Common.showLoader();
    try {
      final data = await productsRepository.getMembershipHistory();
      Common.hideLoader();
      if (data != null) {
        emit(SuccessMembershipHistory(data));
      } else {
        emit(ErrorMembershipHistory());
      }
    } catch (e) {
      print(e);
      emit(ErrorMembershipHistory());
    }
  }

  getMyOrder() async {
    Common.showLoader();
    try {
      final data = await productsRepository.getMyOrder();
      Common.hideLoader();
      if (data != null) {
        emit(SuccessMyOrder(data));
      } else {
        emit(ErrorMyOrder());
      }
    } catch (e) {
      print(e);
      emit(ErrorMyOrder());
    }
  }

  cancelMyOrder(String uuid) async {
    Common.showLoader();
    try {
      final data = await productsRepository.cancelMyOrder(uuid);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessCancelMyOrder());
      } else {
        emit(ErrorCancelMyOrder());
      }
    } catch (e) {
      print(e);
      emit(ErrorCancelMyOrder());
    }
  }
}
