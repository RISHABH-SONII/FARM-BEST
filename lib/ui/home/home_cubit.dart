
import 'package:bakulfresh/repository/IHomeRepository.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakulfresh/utils/common.dart';
import '../../model/supplyChain/add_to_cart_request.dart';
import '../../utils/constants.dart';
import 'home_state.dart';


class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.homeRepository}) : super(LoadingHome()){}

  final IHomeRepository homeRepository;

  getInitial(){
    emit(InitialHome());
  }
  getHome() async {
    print('getHome called');
    Common.showLoader();
    try {
      final homeData = await homeRepository.getHome();
      Common.hideLoader();

      if (homeData != null) {
        if(homeData.data?.user != null) {
          var user = homeData.data!.user!;
          MixpanelController().registerUser(user);
        }

        if(homeData.data?.membership?.status == Constants.active) {
          MixpanelController().home_members(
              homeData.data?.user?.wallet?.balance.toString() ?? "",
              homeData.data?.membership?.expiresAt?.toString() ?? ""
          );
        } else {
          MixpanelController().home_non_members("home", homeData.data?.user?.id ?? "");
        }
        emit(SuccessHome(homeData));
      } else {
        emit(ErrorHome());
      }
    } catch(e, stackTrace) {
      Common.hideLoader();
      print("getHome error: $e");
      print("Stack trace: $stackTrace");
      emit(ErrorHome());
    }
  }
  // getHome() async {
  //   print('getHome called');
  //   Common.showLoader();
  //   print('Loader shown');
  //   try {
  //     print('Calling homeRepository.getHome()...');
  //     final homeData = await homeRepository.getHome();
  //     print('homeRepository.getHome() completed');
  //     Common.hideLoader();
  //     print('Loader hidden');
  //     if (homeData != null) {
  //       print('homeData is not null');
  //       if(homeData.data?.user!=null){
  //         var user = homeData.data?.user;
  //         MixpanelController().registerUser(user!!);
  //       }
  //
  //       if(homeData.data?.membership?.status == Constants.active){
  //         MixpanelController().home_members(
  //             homeData.data?.user?.wallet?.balance.toString()??"",
  //             homeData.data?.membership?.expiresAt?.toString()??""
  //         );
  //       } else {
  //         MixpanelController().home_non_members("home", homeData.data?.user?.id??"");
  //       }
  //       emit(SuccessHome(homeData));
  //     } else {
  //       emit(ErrorHome());
  //     }
  //   }catch(e){
  //     Common.hideLoader();
  //     print("getHome error:$e");
  //     emit(ErrorHome());
  //   }
  // }


  updatePaymentStatus(String? paymentId, String? orderId) async {
    Common.showLoader();
    try {
      final data = await homeRepository.updatePaymentStatus(paymentId, orderId);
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


  addToCart(AddToCartRequest addToCartRequest) async {
    Common.showLoader();
    try {
      final data = await homeRepository.addToCart(addToCartRequest);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessAddFHome(addToCartResponse: data));
      } else {
        emit(ErrorAddFHome());
      }
    } catch (e) {
      print(e);
      emit(ErrorAddFHome());
    }
  }


}
