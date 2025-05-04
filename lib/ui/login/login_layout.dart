// import 'dart:ffi';
// import 'dart:io';
//
// import 'package:bakulfresh/di/di_module.dart';
// import 'package:bakulfresh/ui/landing/landing_cubit.dart';
// import 'package:bakulfresh/ui/login/otp_layout.dart';
// import 'package:bakulfresh/utils/app_colors.dart';
// import 'package:bakulfresh/utils/common.dart';
// import 'package:bakulfresh/utils/constants.dart';
// import 'package:bakulfresh/utils/font_size.dart';
// import 'package:bakulfresh/utils/generic_button.dart';
// import 'package:bakulfresh/utils/mixpanel_controller.dart';
// import 'package:device_info/device_info.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
//
// class LoginLayout extends StatefulWidget{
//   final String? referalCode;
//   const LoginLayout({super.key, required this.referalCode});
//   @override
//   State<StatefulWidget> createState() => _LoginLayout();
// }
//
// class _LoginLayout extends State<LoginLayout>{
//
//   final TextEditingController _controller_mobile = TextEditingController();
//   final TextEditingController _controller_referral = TextEditingController();
//   final bloc = getIt<LandingCubit>();
//   bool enableButton = false;
//
//   @override
//   void initState() {
//     super.initState();
//     /*if(widget.referalCode != null && widget.referalCode!.isNotEmpty && widget.referalCode != "null"){
//       iHaveaReferralCode = true;
//       _controller_referral.text = widget.referalCode!;
//     } else {
//       iHaveaReferralCode = false;
//     }*/
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final MediaQueryData mediaQueryData = MediaQuery.of(context);
//
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(16.0),
//           topRight: Radius.circular(16.0),
//         ),
//       ),
//       child: SafeArea(
//         child: Padding(
//           padding: mediaQueryData.viewInsets,
//           child: SingleChildScrollView(
//             child: Container(
//                 constraints: BoxConstraints(
//                   minHeight: MediaQuery.of(context).size.height * 0.45,
//                 ),
//                 padding: new EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(Constants.loginSignup,
//                         style: TextStyle(
//                             fontSize: Fontsize.heading,
//                             fontFamily: 'Ubuntu',
//                             fontWeight: FontWeight.bold)),
//                     const SizedBox(width: 10, height: 15),
//                     outlinedTextField(
//                       context,
//                       Constants.mobileNumber,
//                       TextField(
//                         maxLength: 10,
//                         autofocus:true,
//                         controller: _controller_mobile,
//                         textAlign: TextAlign.start,
//                         inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                         keyboardType: TextInputType.number,
//                         decoration: const InputDecoration(
//                           labelStyle: TextStyle(
//                             color: Colors.grey,
//                           ),
//                           border: OutlineInputBorder(),
//                           focusedBorder: OutlineInputBorder(),
//                         ),
//                         onChanged: (text){
//                           setState(() {
//                             if(text.length==10){
//                               enableButton = true;
//                             } else {
//                               enableButton = false;
//                             }
//                           });
//                         },
//                       ),
//                     ),
//                     const SizedBox(width: 10, height: 0),
//                     Center(
//                         child: Visibility(
//                             visible: iHaveaReferralCode,
//                             child:outlinedTextField(
//                               context,
//                               Constants.referralCode,
//                               TextField(
//                                 controller: _controller_referral,
//                                 textAlign: TextAlign.start,
//                                 decoration: const InputDecoration(
//                                   labelStyle: TextStyle(
//                                     color: Colors.grey,
//                                   ),
//                                   border: OutlineInputBorder(),
//                                   focusedBorder: OutlineInputBorder(),
//                                 ),
//                               ),
//                             )
//                         )
//                     ),
//                     const SizedBox(width: 10, height: 0),
//                     Visibility(
//                         visible: true,
//                         child: GestureDetector(
//                             onTap: (){
//                               MixpanelController().referalCodeClick("code");
//                               toggleTextVisibility();
//                             },
//                             child: const Text(Constants.IHaveaReferralCode,
//                                 style: TextStyle(
//                                     decoration: TextDecoration.underline,
//                                     fontSize: Fontsize.normal,
//                                     color: AppColors.main,
//                                     fontFamily: 'Ubuntu',
//                                     fontWeight: FontWeight.normal)
//                             )
//                         )
//                     ),
//                     checkBox(),
//                     GenericButton(
//                       text: Constants.next,
//                       onPressed: (){
//                         if(_controller_mobile.text.length == 10) {
//                           if (checkedValue == true) {
//                             Common.closeKeyboard();
//                             FirebaseMessaging.instance.getToken().then((token){
//                               if(token!=null) {
//                                 print("token "+token);
//                                 getDeviceInfo().then((deviceInfo) {
//                                   if(deviceInfo!=null) {
//                                     bloc.register(
//                                         _controller_mobile.text ?? "",
//                                         _controller_referral.text ?? "",
//                                         deviceInfo,
//                                         token
//                                     );
//                                   }
//                                 });
//                               }
//                             });
//
//
//                           } else {
//                             Common.showToast(
//                                 "Please agree terms and condition and then proceed");
//                           }
//                         } else {
//                           Common.showToast(
//                               "Please add valid mobile number to proceed");
//                         }
//                       },
//                       width: double.infinity,
//                       enable: enableButton,
//                     ),
//                     Visibility(
//                       visible: iHaveaReferralCode,
//                       child: const SizedBox(width: 10, height: 50),
//                     )
//                   ],
//                 )
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Container outlinedTextField(context, label, textFormField) {
//     return Container(
//       decoration: const BoxDecoration(color: Colors.white),
//       padding: new EdgeInsets.symmetric(horizontal: 5.0, vertical: 16.0),
//       child: Padding(
//         padding: EdgeInsets.zero,
//         child: Stack(
//           children: <Widget>[
//             Container(
//               margin: EdgeInsets.only(top: 10),
//               child: textFormField
//             ),
//             Positioned(
//               left: 10,
//               top: 3,
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 3),
//                 color: Colors.white,
//                 child: Text(label),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   bool iHaveaReferralCode = false;
//   bool? checkedValue = false;
//   void toggleTextVisibility() {
//     setState(() {
//       iHaveaReferralCode = !iHaveaReferralCode;
//     });
//   }
//
//   StatefulBuilder checkBox(){
//     return StatefulBuilder(
//       builder: (BuildContext context, StateSetter setState) {
//         return CheckboxListTile(
//           title:
//           /*RichText(
//             textAlign: TextAlign.left,
//             text: const TextSpan(
//               style: TextStyle(
//                   fontSize: Fontsize.heading,
//                   fontFamily: 'Ubuntu',
//                   fontWeight: FontWeight.bold),
//               children: <TextSpan>[
//                 TextSpan(
//                     text: 'I agree with ',
//                     style: TextStyle(
//                         decoration: TextDecoration.none,
//                         fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)
//                     ),
//                 TextSpan(
//                     text: 'Terms & Conditions',
//                     style: TextStyle(
//                         decoration: TextDecoration.underline,
//                         fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)
//                     ),
//               ],
//             ),
//           ),*/
//           Row(
//             children: [
//               const Text("I agree with ",
//                   style: TextStyle(
//                       decoration: TextDecoration.none,
//                       fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)),
//                 InkWell(
//                   child: const Text("Terms & Conditions",
//                       style: TextStyle(
//                           decoration: TextDecoration.underline,
//                           fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)
//                   ),
//                   onTap: (){
//                     MixpanelController().tnc_opened();
//                     bloc.openTermsAndCondition();
//                   },
//                 ),
//             ],
//           ),
//           value: checkedValue,
//           checkColor: AppColors.white,
//           activeColor: AppColors.main,
//           onChanged: toggleCheckbox,
//           enabled: true,
//           contentPadding: const EdgeInsets.symmetric(horizontal: 0.0),
//           controlAffinity: ListTileControlAffinity.leading,
//         );
//       },
//     );
//   }
//
//   toggleCheckbox(value){
//     setState(() {
//       checkedValue = value;
//       if(value){
//         MixpanelController().i_agree_clicked();
//       }
//     });
//   }
//
//   Future<Map<String, String>?> getDeviceInfo() async {
//     var deviceModel = "device_model";
//     var androidVersion = "android_version";
//     var iosVersion = "ios_version";
//     var deviceId = "device_id";
//
//     DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
//     if (Platform.isAndroid) {
//       AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
//       Map<String, String> properties = {
//         deviceModel: androidInfo.model,
//         androidVersion: androidInfo.version.release,
//         deviceId: androidInfo.androidId
//       };
//       return properties;
//     } else if (Platform.isIOS) {
//       IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
//       Map<String, String> properties = {
//         deviceModel: iosInfo.utsname.machine,
//         iosVersion: iosInfo.systemVersion,
//         deviceId: iosInfo.identifierForVendor
//       };
//       return properties;
//     }
//     return null;
//   }
//
//   /*Future<String> getFcmToken(){
//     FirebaseMessaging().requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     String? token = await _firebaseMessaging.getToken();
//     print('FCM Token: $token');
//   }*/
//
// }


import 'dart:ffi';
import 'dart:io';

import 'package:bakulfresh/di/di_module.dart';
import 'package:bakulfresh/ui/landing/landing_cubit.dart';
import 'package:bakulfresh/ui/login/otp_layout.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/font_size.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:device_info/device_info.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../model/login/verifyOtp_response.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';

class LoginLayout extends StatefulWidget {
  final String? referalCode;

  const LoginLayout({super.key, required this.referalCode});

  @override
  State<StatefulWidget> createState() => _LoginLayout();
}

class _LoginLayout extends State<LoginLayout> {
  final TextEditingController _controller_mobile = TextEditingController();
  final TextEditingController _controller_referral = TextEditingController();
  final bloc = getIt<LandingCubit>();
  bool enableButton = false;

  @override
  void initState() {
    super.initState();
/*if(widget.referalCode != null && widget.referalCode!.isNotEmpty && widget.referalCode != "null"){
      iHaveaReferralCode = true;
      _controller_referral.text = widget.referalCode!;
    } else {
      iHaveaReferralCode = false;
    }*/
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: mediaQueryData.viewInsets,
          child: SingleChildScrollView(
            child: Container(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.45,
                ),
                padding: new EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(Constants.loginSignup, style: TextStyle(fontSize: Fontsize.heading, fontFamily: 'Ubuntu', fontWeight: FontWeight.bold)),
                    const SizedBox(width: 10, height: 15),
                    outlinedTextField(
                      context,
                      Constants.mobileNumber,
                      TextField(
                        maxLength: 10,
                        autofocus: true,
                        controller: _controller_mobile,
                        textAlign: TextAlign.start,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelStyle: TextStyle(
                            color: Colors.grey,
                          ),
                          border: OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(),
                        ),
                        onChanged: (text) {
                          setState(() {
                            if (text.length == 10) {
                              enableButton = true;
                            } else {
                              enableButton = false;
                            }
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 10, height: 0),
                    Center(
                        child: Visibility(
                            visible: iHaveaReferralCode,
                            child: outlinedTextField(
                              context,
                              Constants.referralCode,
                              TextField(
                                controller: _controller_referral,
                                textAlign: TextAlign.start,
                                decoration: const InputDecoration(
                                  labelStyle: TextStyle(
                                    color: Colors.grey,
                                  ),
                                  border: OutlineInputBorder(),
                                  focusedBorder: OutlineInputBorder(),
                                ),
                              ),
                            ))),
                    const SizedBox(width: 10, height: 0),
                    Visibility(
                        visible: true,
                        child: GestureDetector(
                            onTap: () {
                              MixpanelController().referalCodeClick("code");
                              toggleTextVisibility();
                            },
                            child: const Text(Constants.IHaveaReferralCode, style: TextStyle(decoration: TextDecoration.underline, fontSize: Fontsize.normal, color: AppColors.main, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)))),
                    checkBox(),
                    GenericButton(
                      text: Constants.next,
                      onPressed: () async {
                        if (_controller_mobile.text.length == 10) {
                          if (checkedValue == true) {
                            Common.closeKeyboard();
                            String token = "";
                            try{
                              token = await FirebaseMessaging.instance.getToken() ?? "";
                            }catch(e){
                             print("Token Error:- ${e}");
                            }
                            if (token != null) {
                              print("token " + token);
                              getDeviceInfo().then((deviceInfo) {
                                if (deviceInfo != null) {
                                  bloc.register(_controller_mobile.text ?? "", _controller_referral.text ?? "", deviceInfo, token);
                                }
                              });
                            }
                          } else {
                            Common.showToast("Please agree terms and condition and then proceed");
                          }
                        } else {
                          Common.showToast("Please add valid mobile number to proceed");
                        }
                      },
                      width: double.infinity,
                      enable: enableButton,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Visibility(
                          visible: Platform.isIOS,
                          child: GestureDetector(
                              onTap: () {
                                getIt<SharedPref>().saveSessionToken(
                                    VerifyOtpResponse(data: VerifyOtpData(accessToken: "FK2cDOQrOFczFDJdzxLrFH00VgmZCLqSIsULy6i7kXRpTVgGJVZYbwrMvd2HaPx70vl5UmoVd-I6pB5Jn4ReSIn79nTSELxltCZVWFHmIrnfFfhk5XGy8LaOEIyxpmotPVQAhnmIDd1PE4Ut3urIDhkjt-ReNR69VIITkbSSVKrpdxF-SL1JyEbVNlD1jkABI7LHTCV_OtcnvK6pvlDtjN38WrrErM2FHfg3NxQeT-gSkg9In3MeZx3YtQf0KsU9gHyA-8yn9ZtcNTeKnrVJCciK_aDInYSrfEkQq8spcMhSrTlzOWPmk134pzaFzFrRUiqKGqcWKNl-7CqmrwsoGJsES9Ki51vXjiEThAgqdenr1WDRer-M-YRZhqPgUu8C1rkMO4mRf7LB7nxl8tAm36uEd0522z_cx2eSNTPR5UwEwT0-yHewgloEGNc5HbLwTBbK3TsOooJ4z7Eu30OZHyq7EwRtTBu2INmDRwpGvHyJ4soxw0O671H0NZpGR1p5UFcZFRmNyjBu_p43CkiODjruC16iQCjbZlJVlqx64wjHniSknrpO8oWUai-W1dWjT3_I3cS0CMZa5VusleKsES5D0mLvPEETi8TsWne1wJl586beWozH81R2MBZjbrG3qDdPfFXLi_MPUOmR9SLuGBXDk9JuARpHLlTeuqlGR8A"), address: true));
                                WidgetsBinding.instance.addPostFrameCallback((_) => Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));
                              },
                              child: const Text("Continue as Guest", style: TextStyle(decoration: TextDecoration.underline, fontSize: Fontsize.normal, color: AppColors.main, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal))),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: iHaveaReferralCode,
                      child: const SizedBox(width: 10, height: 50),
                    )
                  ],
                )),
          ),
        ),
      ),
    );
  }

  Container outlinedTextField(context, label, textFormField) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white),
      padding: new EdgeInsets.symmetric(horizontal: 5.0, vertical: 16.0),
      child: Padding(
        padding: EdgeInsets.zero,
        child: Stack(
          children: <Widget>[
            Container(margin: EdgeInsets.only(top: 10), child: textFormField),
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
    );
  }

  bool iHaveaReferralCode = false;
  bool? checkedValue = false;

  void toggleTextVisibility() {
    setState(() {
      iHaveaReferralCode = !iHaveaReferralCode;
    });
  }

  StatefulBuilder checkBox() {
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return CheckboxListTile(
          title:
/*RichText(
            textAlign: TextAlign.left,
            text: const TextSpan(
              style: TextStyle(
                  fontSize: Fontsize.heading,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.bold),
              children: <TextSpan>[
                TextSpan(
                    text: 'I agree with ',
                    style: TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)
                    ),
                TextSpan(
                    text: 'Terms & Conditions',
                    style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)
                    ),
              ],
            ),
          ),*/
          Row(
            children: [
              const Text("I agree with ", style: TextStyle(decoration: TextDecoration.none, fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)),
              InkWell(
                child: const Text("Terms & Conditions", style: TextStyle(decoration: TextDecoration.underline, fontSize: Fontsize.normal, color: AppColors.grey, fontFamily: 'Ubuntu', fontWeight: FontWeight.normal)),
                onTap: () {
                  MixpanelController().tnc_opened();
                  bloc.openTermsAndCondition();
                },
              ),
            ],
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

  toggleCheckbox(value) {
    setState(() {
      checkedValue = value;
      if (value) {
        MixpanelController().i_agree_clicked();
      }
    });
  }

  Future<Map<String, String>?> getDeviceInfo() async {
    var deviceModel = "device_model";
    var androidVersion = "android_version";
    var iosVersion = "ios_version";
    var deviceId = "device_id";

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      Map<String, String> properties = {deviceModel: androidInfo.model, androidVersion: androidInfo.version.release, deviceId: androidInfo.androidId};
      return properties;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      Map<String, String> properties = {deviceModel: iosInfo.utsname.machine, iosVersion: iosInfo.systemVersion, deviceId: iosInfo.identifierForVendor};
      return properties;
    }
    return null;
  }

/*Future<String> getFcmToken(){
    FirebaseMessaging().requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    String? token = await _firebaseMessaging.getToken();
    print('FCM Token: $token');
  }*/
}
