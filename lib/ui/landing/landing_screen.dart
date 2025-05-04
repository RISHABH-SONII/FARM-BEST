import 'dart:developer';

import 'package:bakulfresh/ui/landing/landing_cubit.dart';
import 'package:bakulfresh/ui/login/otp_layout.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/kommunicateHelper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:bakulfresh/ui/login/login_layout.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../di/di_module.dart';
import '../../model/login/verifyOtp_response.dart';
import '../../utils/common.dart';
import '../../utils/dynamic_link_provider.dart';
import '../../utils/font_size.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../termsAndCondition/terms_conditions.dart';

class LandingScreen extends StatefulWidget {
  String? referalCode;
  LandingScreen({Key? key, required this.referalCode}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _LandingScreen();
}

class _LandingScreen extends State<LandingScreen> {
  final bloc = getIt<LandingCubit>();

  final PageController _pageController = PageController();
  final List<String> images = [
    'assets/images/ic_landing_first.png',
    'assets/images/ic_landing_second.png',
    'assets/images/ic_landing_third.png',
  ];
  final List<String> titles = [
    Constants.eatFarmFresh,
    Constants.indiaFirstMonthly,
    Constants.noMinimumOrderNoPackaging,
  ];
  int _currentPage = 0;
  bool _getStartedVisiblity = false;

  @override
  void initState() {
    super.initState();
    WidgetsFlutterBinding.ensureInitialized();

    DynamicLinkProvider().initDynamicLink(context, (code) async {
      if (mounted) {
        VerifyOtpResponse? result = await getIt<SharedPref>().getSessionToken();
        if (result?.data.accessToken == null) {
          setState(() {
            Navigator.pushNamedAndRemoveUntil(
                context, Routes.landingScreen, (route) => false,
                arguments: code);
          });
        } else {
          print("Already logged in!");
        }
      } else {
        print("not mounted");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    print(
        "Width ${MediaQuery.sizeOf(context).width} Height ${MediaQuery.sizeOf(context).height}");
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: BlocProvider<LandingCubit>.value(
            value: getIt<LandingCubit>(),
            child: Scaffold(
              extendBody: true,
              backgroundColor: Colors.white,
              appBar: Common.getCommonAppBar(),
              body: BlocBuilder<LandingCubit, RegisterState>(
                  builder: (context, state) {
                if (state is InitialState) {
                } else if (state is SuccessRegister) {
                  WidgetsBinding.instance.addPostFrameCallback(
                      (_) => otpFunction(state.registerResponse.mobileNumber));
                } else if (state is SuccessVerifyOtp) {
                  WidgetsBinding.instance.addPostFrameCallback(
                      (_) => verifiedGoHome(state.otpResponse));
                } else if (state is OpenTermsAndCondition) {
                  WidgetsBinding.instance.addPostFrameCallback((_) =>
                      openTermsAndCondition(Constants.termsAndCondition));
                } else if (state is SuccessResendOtp) {
                  //print
                }
                return Column(
                  children: [
                    Expanded(
                        child: PageView.builder(
                            controller: _pageController,
                            itemCount: images.length,
                            onPageChanged: (index) {
                              setState(() {
                                _currentPage = index;
                              });
                              toggleVisibility(index);
                            },
                            itemBuilder: (context, index) {
                              return Container(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    _currentPage == (images.length - 1)
                                        ? SizedBox.shrink()
                                        : const SizedBox(
                                            width: 10,
                                            height: 60,
                                          ),
                                    _currentPage == (images.length - 1)
                                        ? SizedBox.shrink()
                                        : Image.asset(
                                            'assets/images/farmsbest.png',
                                            width: 120,
                                          ),
                                    Center(
                                      child: Column(
                                        children: [
                                          const SizedBox(
                                            width: 10,
                                            height: 30,
                                          ),
                                          Image.asset(
                                            images[index],
                                            width: 220,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                            height: 30,
                                          ),
                                          Center(
                                            child: _getTitles(index),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                            height: 30,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Visibility(
                                      visible: _getStartedVisiblity,
                                      child: GenericButton(
                                        text: Constants.getStarted,
                                        onPressed: () {
                                          MixpanelController().getStarted();
                                          openBottomSheetLogin(
                                              context,
                                              LoginLayout(
                                                referalCode: widget.referalCode,
                                              ));
                                        },
                                        width: null,
                                        enable: true,
                                      ),
                                    )
                                  ],
                                ),
                              );
                            })),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 50.0),
                                child: Padding(
                                  padding: providePadding(_getStartedVisiblity),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: _pageIndicator(),
                                  ),
                                )),
                          ),
                          Visibility(
                              visible: !_getStartedVisiblity,
                              child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: InkWell(
                                    child: const Text(
                                      Constants.next,
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    onTap: () {
                                      nextPage();
                                    },
                                  )))
                        ]),
                    const SizedBox(
                      height: 20,
                    )
                  ],
                );
              }),
            )),
      ),
    );
  }

  List<Widget> _pageIndicator() {
    List<Widget> indicators = [];
    for (int i = 0; i < images.length; i++) {
      indicators.add(Container(
        width: 8.0,
        height: 8.0,
        margin: EdgeInsets.symmetric(horizontal: 4.0),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == i ? Colors.blue : Colors.grey),
      ));
    }
    return indicators;
  }

  RichText _getTitles(index) {
    switch (index) {
      case 0:
        return RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
                fontSize: Fontsize.heading,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.bold),
            children: <TextSpan>[
              TextSpan(
                  text: 'Order fresh  \n',
                  style: TextStyle(
                    color: AppColors.main,
                  )),
              TextSpan(
                  text: 'Fruits & Vegetables',
                  style: TextStyle(
                    color: Colors.black,
                  )),
              // TextSpan(
              //     text: '₹399/month ',
              //     style: TextStyle(
              //       color: AppColors.main,
              //     )),
            ],
          ),
        );
      case 1:
        return RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
                fontSize: Fontsize.heading,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.bold),
            children: <TextSpan>[
              TextSpan(
                  text: 'Get Best Quality,\n',
                  style: TextStyle(
                    color: AppColors.main,
                  )),
              TextSpan(
                  text:
                      'Price & Customer Service',
                  style: TextStyle(
                    color: Colors.black,
                  )),
            ],
          ),
        );
        break;
      case 2:
        return RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
                fontSize: Fontsize.heading,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.bold),
            children: <TextSpan>[
              TextSpan(
                  text: 'Get Daily Offers & Cheapest\n',
                  style: TextStyle(
                    color: AppColors.main,
                  )),
              TextSpan(
                  text: 'Essentials Everyday',
                  style: TextStyle(
                    color: Colors.black,
                  )),
            ],
          ),
        );
    }
    return RichText(text: const TextSpan(text: ""));
  }

  void toggleVisibility(index) {
    setState(() {
      if (index == 2) {
        _getStartedVisiblity = true;
      } else {
        _getStartedVisiblity = false;
      }
    });
  }

  EdgeInsets providePadding(getStartedVisiblity) {
    if (getStartedVisiblity) {
      return const EdgeInsets.all(0);
    } else {
      return const EdgeInsets.only(left: 66.0);
    }
  }

  openBottomSheetLogin(BuildContext context, layout) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (BuildContext context) {
        return layout;
      },
    ).whenComplete(() {
      if (layout is OTPLayout) {
        bloc.emit(LoadingRegister());
      }
    });
  }

  /*openBottomSheetOTP(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return LoginLayout();
      },
    );
  }*/

  openTermsAndCondition(String title) {
    //openBottomSheetLogin(context,  TermsAndConditionLayout());
    WidgetsBinding.instance.addPostFrameCallback((_) => Navigator.of(context)
        .pushNamed(Routes.termsAndCondition,
            arguments: TermsAndConditionParams(title: title)));
  }

  otpFunction(mobNumber) {
    Navigator.pop(context);
    openBottomSheetLogin(context, OTPLayout(mobileNumber: mobNumber));
  }

  verifiedGoHome(VerifyOtpResponse verifyOtpResponse) {
    bloc.customInitialEmit();
    log("VERIFY OTP RESPONSE ${verifyOtpResponse.address}");
    getIt<SharedPref>().saveSessionToken(verifyOtpResponse);
    //KommunicateHelper().login();
    //key storepassword 123456
    //key name arpit
    if (verifyOtpResponse.address == false) {
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          Navigator.pushNamedAndRemoveUntil(
              context, Routes.addressScreen, (route) => false));
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          Navigator.pushNamedAndRemoveUntil(
              context, Routes.mainScreen, (route) => false));
    }
  }

  nextPage() {
    _pageController.nextPage(
        duration: const Duration(milliseconds: 400), curve: Curves.easeIn);
  }
}
