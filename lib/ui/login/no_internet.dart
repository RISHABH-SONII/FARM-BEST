import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/generic_button_white.dart';

class NoInternet extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _NoInternet();
}

class _NoInternet extends State<NoInternet> {
  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);
    return Scaffold(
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
                                'assets/images/ic_no_internet.png',
                                width: 100,
                                height: 100
                            ),
                            const Center(
                              child: Text(Constants.noInternt,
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
                              child: Text(Constants.pleaseCheckYourInternet,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: Fontsize.normal2,
                                      fontFamily: 'Ubuntu',
                                      fontWeight: FontWeight.bold)
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 10, height: 15),
                        GenericButtonWhite(
                          text: Constants.reopen,
                          onPressed: (){
                            checkInternetConnectivity();
                          },
                          width: null,
                        ),
                      ]
                  )
              )
          )
      ),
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
