import 'dart:io';

import 'package:bakulfresh/env/enviroment.dart';
import 'package:bakulfresh/ui/category/category_screen.dart';
import 'package:bakulfresh/ui/category/category_state.dart';
import 'package:bakulfresh/ui/helpAndSupport/help_screen.dart';
import 'package:bakulfresh/ui/termsAndCondition/terms_conditions.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../di/di_module.dart';
import '../../env/staging_config.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/routes.dart';

class MenuScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _MenuScreen();
}

class _MenuScreen extends State<MenuScreen> {
  bool isChecked = false;

  String? appVersion = null;
  Object? somethingChanged;

  @override
  void initState() {
    super.initState();
    getVersion();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return WillPopScope(
        child: Container(
          color: Colors.white,
          child: SafeArea(
            child: Scaffold(
              appBar: Common.getCommonAppBar(),
              body: Container(
                color: AppColors.white,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      Row(children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back),
                          onPressed: () {
                            Navigator.pop(context, somethingChanged == true);
                          },
                        ),
                        const Text(Constants.menu,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                fontSize: Fontsize.heading1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.bold)),
                      ]),
                      Column(
                        children: [
                          InkWell(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                width: screenWidth,
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 5.0, AppColors.greyLight3),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/ic_profile.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      const Expanded(
                                          child: Text(Constants.myProfile,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                  FontWeight.normal))),
                                      Image.asset(
                                        'assets/images/ic_arrow_forward.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            onTap: () async {
                              somethingChanged = await Navigator.of(context).pushNamed(Routes.profileScreen);
                              if(somethingChanged != null && somethingChanged == true){
                                setup();
                              }
                            },
                          ),
                          InkWell(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                width: screenWidth,
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 5.0, AppColors.greyLight3),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/icons/ic_membership_history.svg',
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      const Expanded(
                                          child: Text(Constants.refer_and_earn,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                  FontWeight.normal))),
                                      Image.asset(
                                        'assets/images/ic_arrow_forward.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            onTap: () async {
                              // MixpanelController().my_membership_history_clicked();
                              Navigator.of(context).pushNamed(Routes.refer);
                            },
                          ),
                          InkWell(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                width: screenWidth,
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 5.0, AppColors.greyLight3),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/icons/ic_nav_explore.png',
                                        color: Colors.black,
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      const Expanded(
                                          child: Text(Constants.orders,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                  FontWeight.normal))),
                                      Image.asset(
                                        'assets/images/ic_arrow_forward.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            onTap: () async {
                              MixpanelController().my_orders_clicked();
                              somethingChanged = await Navigator.of(context).pushNamed(Routes.pastOrders);
                            },
                          ),
                          /*InkWell(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                width: screenWidth,
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 5.0, AppColors.greyLight3),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/ic_refer.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      const Expanded(
                                          child: Text(Constants.referAfriend,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                  FontWeight.normal))),
                                      Image.asset(
                                        'assets/images/ic_arrow_forward.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            onTap: () {
                              MixpanelController().referral_click();
                              WidgetsBinding.instance.addPostFrameCallback(
                                      (_) => Navigator.of(context).pushNamed(Routes.refer));
                            },
                          ),*/
                          InkWell(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                width: screenWidth,
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 5.0, AppColors.greyLight3),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/ic_helpsupport.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      const Expanded(
                                          child: Text(Constants.helpSupport,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                  FontWeight.normal))),
                                      Image.asset(
                                        'assets/images/ic_arrow_forward.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            onTap: () {
                              WidgetsBinding.instance.addPostFrameCallback(
                                      (_) => Navigator.of(context).pushNamed(Routes.helpScreen));
                            },
                          ),
                          InkWell(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                width: screenWidth,
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 5.0, AppColors.greyLight3),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/ic_termscondition.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      const Expanded(
                                          child: Text(Constants.termscondition,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                  FontWeight.normal))),
                                      Image.asset(
                                        'assets/images/ic_arrow_forward.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            onTap: () {
                              WidgetsBinding.instance.addPostFrameCallback((_) =>
                                  openTermsAndCondition(Constants.termsAndCondition));
                            },
                          ),
                          InkWell(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                width: screenWidth,
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 5.0, AppColors.greyLight3),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/ic_termscondition.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      const Expanded(
                                          child: Text(Constants.privacyPolicy,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                  FontWeight.normal))),
                                      Image.asset(
                                        'assets/images/ic_arrow_forward.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            onTap: () {
                              WidgetsBinding.instance.addPostFrameCallback((_) =>
                                  openTermsAndCondition(Constants.privacyPolicy));
                            },
                          ),
                          Text("App Version \n $appVersion \n Farmsbest product of Elite Supply chain LLP ",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: Fontsize.normal1,
                                  color: AppColors.grey,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                          const SizedBox(
                            height: 20,
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),),
          ),
        ),
        onWillPop: () async {
          Navigator.pop(context, somethingChanged == true);
          return true;
        }
    );
  }

  getVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    setState(() {
      if(Environment().config is StagingConfig) {
        // version;
      }
      appVersion = version;
    });
  }

  openTermsAndCondition(String title){
    //openBottomSheetLogin(context,  TermsAndConditionLayout());
    WidgetsBinding.instance.addPostFrameCallback(
            (_) => Navigator.of(context).pushNamed(
                Routes.termsAndCondition, arguments: TermsAndConditionParams(title: title)
            )
    );
  }

  openBottomSheetLogin(BuildContext context, layout) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return layout;
      },
    );
  }



}
