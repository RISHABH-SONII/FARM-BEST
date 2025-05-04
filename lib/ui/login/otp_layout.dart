import 'dart:async';
import 'dart:ffi';
import 'dart:math';

import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/font_size.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../../di/di_module.dart';
import '../landing/landing_cubit.dart';

class OTPLayout extends StatefulWidget{
  final String mobileNumber;
  const OTPLayout({super.key, required this.mobileNumber});

  @override
  State<StatefulWidget> createState() => _OTPLayout();
}

class _OTPLayout extends State<OTPLayout> with CodeAutoFill{

  final bloc = getIt<LandingCubit>();
  late Timer _timer;
  int _start = 30;
  bool buttonEnable = false;
  String otp = "";

  Color? timerColor = AppColors.white;

  @override
  void initState()  {
    _listenOtp();

    SmsAutoFill().getAppSignature.then((signature) {
      setState(() {
        var appSignature = signature;
      });
    });

    startTimer();
    super.initState();
  }

  @override
  void codeUpdated() {
    print("codeUpdated: $code");
  }

  void _listenOtp() async {
    await SmsAutoFill().listenForCode();
    print("OTP Listen is called");
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(
          fontSize: 20, color: Colors.black87, fontWeight: FontWeight.w300),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey),
        borderRadius: BorderRadius.circular(16),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.main),
      borderRadius: BorderRadius.circular(8),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        color: AppColors.white,
      ),
    );

    return Container(
      color: AppColors.transparent1,
      child: SafeArea(
        child: Padding(
          padding: mediaQueryData.viewInsets,
          child: SingleChildScrollView(
            child: Container(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.42,
                ),
                padding: new EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 10, height: 25),
                    const Text(Constants.otpVerification,
                        style: TextStyle(
                            fontSize: Fontsize.heading,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.bold)),
                    const SizedBox(width: 10, height: 15),
                    Text("${Constants.enterFourDigitOtpSend}${widget.mobileNumber}",
                        style: const TextStyle(
                            fontSize: Fontsize.normal,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.normal)),
                    const SizedBox(width: 10, height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: PinFieldAutoFill(
                        currentCode: otp,
                        decoration:  BoxLooseDecoration(
                            radius: const Radius.circular(12),
                            strokeColorBuilder: const FixedColorBuilder(AppColors.main)),
                        codeLength: 6,
                        cursor: Cursor(
                          width: 1,
                          color: AppColors.grey,
                          enabled: true,
                        ),
                        onCodeChanged: (code) {
                          otp = code??"";
                          setState(() {
                            if(code?.length!=6) {
                              buttonEnable = false;
                            } else {
                              buttonEnable = true;
                              bloc.verifyOtp(widget.mobileNumber,otp);
                            }
                          });
                          print("OnCodeChanged : $code");
                        },
                        onCodeSubmitted: (val) {
                          /*setState(() {
                            buttonEnable = true;
                          });
                          bloc.verifyOtp(widget.mobileNumber,otp);
                          print("OnCodeSubmitted : $val");*/
                        },
                      )
                      /*Pinput(
                        length: 6,
                        defaultPinTheme: defaultPinTheme,
                        focusedPinTheme: focusedPinTheme,
                        submittedPinTheme: submittedPinTheme,
                        keyboardType: TextInputType.number,
                        autofocus: true,
                        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                        showCursor: true,
                        onCompleted: (pin){
                          setState(() {
                            buttonEnable = true;
                          });
                          bloc.verifyOtp(widget.mobileNumber,otp);
                        },
                        onChanged: (pin){
                          setState(() {
                            if(pin.length!=6) {
                              buttonEnable = false;
                            }
                          });
                          otp = pin;
                        },
                      ),*/
                    ),
                    const SizedBox(width: 10, height: 15),
                    Row(
                      children:  [
                        Expanded(
                          child: Text(
                              "$_start Sec",
                              style:  TextStyle(
                                  fontSize: Fontsize.normal,
                                  fontFamily: 'Ubuntu',
                                  color: timerColor,
                                  fontWeight: FontWeight.bold)),
                        ),
                        InkWell(
                          onTap: (){
                            if(_start==0){
                              bloc.resendOtp(widget.mobileNumber);
                              _start = 30;
                              startTimer();
                            }
                          },
                          child: resendOtp(),
                        )
                      ],
                    ),
                    const SizedBox(width: 10, height: 25),
                    GenericButton(
                      text: Constants.verify,
                      onPressed: (){
                        if(buttonEnable) {
                          bloc.verifyOtp(widget.mobileNumber, otp);
                        } else {
                          Common.showToast("Please enter 6 digit otp");
                        }
                      },
                      width: double.infinity,
                      enable: buttonEnable,
                    ),
                    Visibility(
                      visible: iHaveaReferralCode,
                      child: const SizedBox(width: 10, height: 50),
                    )
                  ],
                )
            ),
          ),
        ),
      ),
    );
  }

  Container outlinedTextField(context, label) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white),
      padding: new EdgeInsets.symmetric(horizontal: 5.0, vertical: 16.0),
      child: Padding(
        padding: EdgeInsets.zero,
        child: Stack(
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(top: 10),
              child: const TextField(
                textAlign: TextAlign.start,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  //labelText: "Email ID",
                  labelStyle: TextStyle(
                    color: Colors.grey,
                  ),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(),
                ),
              ),
            ),
            Positioned(
              left: 10,
              top: 3,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3),
                color: Colors.white,
                child: Text(label),
              ),
            )
          ],
        ),
      ),
      /**/
    );
  }

  bool iHaveaReferralCode = false;
  bool? checkedValue = false;
  void toggleTextVisibility() {
    setState(() {
      iHaveaReferralCode = !iHaveaReferralCode;
    });
  }

  StatefulBuilder checkBox(){
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return CheckboxListTile(
          title: const Text(
              Constants.iAgreeWithTermsAndCondition,
              style: TextStyle(
                  fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)
          ),
          value: checkedValue,
          checkColor: AppColors.white,
          activeColor: AppColors.main,
          onChanged: toggleCheckbox,
          enabled: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 0.0),
          controlAffinity: ListTileControlAffinity.leading,
        );
      },
    );
  }

  toggleCheckbox(value){
    setState(() {
      checkedValue = value;
    });
  }


  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec, (Timer timer) {
        if (_start == 0) {
          setState(() {
            timerColor = AppColors.white;
            timer.cancel();
          });
        } else {
          setState(() {
            timerColor = AppColors.grey;
            _start--;
          });
        }
      },
    );
  }

  Widget resendOtp(){
    if(_start==0){
      return const Text(Constants.resendOtp,
          style: TextStyle(
          fontSize: Fontsize.normal,
          fontFamily: 'Ubuntu',
          color: AppColors.main,
          fontWeight: FontWeight.normal)
      );
    } else {
      return const Text(Constants.resendOtp,
          style: TextStyle(
              fontSize: Fontsize.normal,
              fontFamily: 'Ubuntu',
              color: AppColors.mainLight,
              fontWeight: FontWeight.normal)
      );
    }
  }


  @override
  void dispose() {
    SmsAutoFill().unregisterListener();
    _timer.cancel();
    super.dispose();
  }

}
