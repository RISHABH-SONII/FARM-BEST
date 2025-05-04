import 'package:bakulfresh/model/help/help_response.dart';
import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/repository/IHomeRepository.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/ui/helpAndSupport/help_state.dart';
import 'package:bakulfresh/ui/pastOrders/my_order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/placeOrders/place_order_request.dart';
import '../../utils/common.dart';

class HelpCubit extends Cubit<HelpState> {
  HelpCubit({required this.homeRepository})
      : super(LoadingHelp()) {}

  final IHomeRepository homeRepository;

  getFaq() async {
    Common.showLoader();
    try {
      final data = await homeRepository.getFaq();
      Common.hideLoader();
      if (data != null) {
        emit(SuccessHelp(data));
      } else {
        emit(ErrorHelp());
      }
    } catch (e) {
      print(e);
      emit(ErrorHelp());
    }
  }
}
