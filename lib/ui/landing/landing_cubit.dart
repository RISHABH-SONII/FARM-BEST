import 'dart:math';

import 'package:bakulfresh/model/login/resendOtp_response.dart';
import 'package:bakulfresh/model/login/verifyOtp_response.dart';
import 'package:bakulfresh/model/login/register_response.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../repository/IUserRepository.dart';

part 'landing_state.dart';

class LandingCubit extends Cubit<RegisterState> {
  LandingCubit({required this.userRepository}) : super(LoadingRegister()){
    /*register(
        "7943789278932",
        "askjn"
    );*/
  }

  int count = 1;
  final IUserRepository userRepository;

  customInitialEmit(){
    emit(InitialState());
  }

  register(String number, String referral, Map<String, String> device_info, String token) async {
    MixpanelController().get_otp(number, referral);
    Common.showLoader();
    try {
      final loginData = await userRepository.register(
          number: number, referral: referral, device_info: device_info, fcm_id: token
      );
      Common.hideLoader();
      Future.delayed(Duration(milliseconds: 300), () {
        if (loginData != null) {
          emit(SuccessRegister(loginData));
        } else {
          emit(ErrorRegister());
        }
      });
    }catch(e){
      print(e);
      emit(ErrorRegister());
    }
  }

  verifyOtp(String number, String otp) async {
    Common.showLoader();
    MixpanelController().verify_otp();
    try {
      final verify = await userRepository.verifyOtp(number: number, otp: otp);
      Common.hideLoader();
      if (verify != null) {
        emit(SuccessVerifyOtp(verify));
      } else {
        emit(ErrorVerifyOtp());
      }
    }catch(e,stackTrace){
      print("ERROR "+e.toString());
      print("STACKTRACE ${stackTrace}");
      emit(ErrorVerifyOtp());
    }
  }

  resendOtp(String number) async {
    count = count + 1;
    MixpanelController().resend_otp( count.toString());
    Common.showLoader();
    try {
      final resend = await userRepository.resendOtp(number: number);
      Common.hideLoader();
      if (resend != null) {
        emit(SuccessResendOtp(resend));
      } else {
        emit(ErrorResendOtp());
      }
    }catch(e){
      print(e);
      emit(ErrorResendOtp());
    }
  }

  void openTermsAndCondition() {
    emit(OpenTermsAndCondition());
  }

}
