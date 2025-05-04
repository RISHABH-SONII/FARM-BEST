import 'dart:async';

import 'package:bakulfresh/utils/dynamic_link_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../di/di_module.dart';
import '../../model/login/verifyOtp_response.dart';
import '../../utils/common.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../landing/landing_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  final bloc = getIt<LandingCubit>();

  @override
  void initState() {
    super.initState();
    startTimer(context);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Common.getCommonAppBar(),
      body: Center(
          child: Image.asset(
        'assets/images/farmsbest.png',
        width: 150,
      )),
    );
  }

  void startTimer(BuildContext context) async {
    _timer = Timer(const Duration(seconds: 1), () async {
      VerifyOtpResponse? result = await getIt<SharedPref>().getSessionToken();
      if ( result?.data.accessToken != null) {
        //Navigator.of(context).pushReplacementNamed(Routes.mainScreen);
        Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false);
      } else {
        //Navigator.of(context).pushReplacementNamed(Routes.landingScreen);
        Navigator.pushNamedAndRemoveUntil(context, Routes.landingScreen, (route) => false);
      }
    });
  }

}
