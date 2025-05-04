import 'dart:io';

import 'package:bakulfresh/utils/app_colors.dart';
// import 'package:connectivity/connectivity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/generic_button_white.dart';

class AppUpdate extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _AppUpdate();
}

class _AppUpdate extends State<AppUpdate> {
  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);
    return WillPopScope(
      child:  Scaffold(
        backgroundColor: AppColors.white,
        appBar: Common.getCommonAppBar(),
        body: Padding(
            padding: mediaQueryData.viewInsets,
            child: Center(
                child: Container(
                    padding: new EdgeInsets.all(16.0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListView(
                            shrinkWrap: true,
                            children:  [
                              Image.asset(
                                  'assets/images/farmsbest.png',
                                  width: 100,
                                  height: 100
                              ),
                              const SizedBox(width: 10, height: 15),
                              const Center(
                                child: Text(Constants.newAppUpdate,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: Fontsize.heading,
                                        fontFamily: 'Ubuntu',
                                        color: AppColors.main,
                                        fontWeight: FontWeight.bold)
                                ),
                              ),
                              const SizedBox(width: 10, height: 15),
                              const Center(
                                child: Text(Constants.pleaseUpdateYourApp,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: Fontsize.normal2,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.normal)
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 10, height: 15),
                          GenericButtonWhite(
                            text: Constants.update,
                            onPressed: (){
                              if (Platform.isAndroid || Platform.isIOS) {
                                final appId = Platform.isAndroid ? 'com.farmsbest' : 'YOUR_IOS_APP_ID';
                                final url = Uri.parse(
                                  Platform.isAndroid
                                      ? "https://play.google.com/store/apps/details?id=$appId"
                                      : "https://apps.apple.com/app/id$appId",
                                );
                                launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              }
                            },
                            width: null,
                          ),
                        ]
                    )
                )
            )
        ),
      ),
      onWillPop: () async {
        return false;
      },
    );

  }

  checkInternetConnectivity() async {
    Navigator.pop(context);
    // var connectivityResult = await (Connectivity().checkConnectivity());
    // setState(() {
    //   if (connectivityResult == ConnectivityResult.none) {
    //     Common.showToast("No internet connection");
    //     // No internet connection
    //   } else {
    //     // Internet connection is available
    //     Navigator.pop(context);
    //   }
    // });
  }
}
