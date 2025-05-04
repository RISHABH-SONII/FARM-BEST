import 'dart:developer';
import 'dart:ffi';
import 'dart:io';

import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../di/di_module.dart';
import '../../utils/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/kommunicateHelper.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import 'active_membership_card.dart';
import 'logout_screen.dart';

class ProfileScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ProfileScreen();
}

class _ProfileScreen extends State<ProfileScreen> {
  User? user;
  Membership? membership;
  String? formatedAddress;
  String? buttonText;
  Object? somethingChanged;
  bool? showButton = false;

  @override
  void initState() {
    super.initState();
    somethingChanged = null;
    setup();
  }

  setup() async {
    user = await getUser();
    membership = await getMembership();
    setState(() {
      if (user?.address?.flatNumber == null && user?.address?.type == null) {
        formatedAddress = Constants.addDeliveryAddress;
        buttonText = Constants.add;
        showButton = false;
      } else {
        log("ADDRESS DATA ${user!.address!.toJson()}");
        if (user!.address!.type!.toUpperCase() == "HOUSE") {
          if(user!.address!.landmark!=null){
            formatedAddress = "${user!.address!.landmark}, ";
          }
          if(user!.address!.address!=null){
            formatedAddress = "$formatedAddress ${user!.address!.address}";
          }
        }
        else {
          formatedAddress = "";
          if (user?.address?.flatNumber != null) {
            formatedAddress = "${user?.address?.flatNumber}, ";
          }
          if (user?.address?.block != null) {
            formatedAddress = "$formatedAddress ${user?.address?.block}, ";
          }
          if (user?.address?.building != null &&
              user?.address?.building?.name != null) {
            formatedAddress =
                "$formatedAddress ${user?.address?.building?.name}, ";
          }
          if (user?.address?.address != null) {
            formatedAddress =
                "$formatedAddress ${user?.address?.address}, ";
          }
          // if (user?.address?.building?.city != null) {
          //   formatedAddress =
          //       "$formatedAddress ${user?.address?.building?.city}, ";
          // }
        }

        buttonText = Constants.change_small;
        showButton = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Common.getCommonAppBar(),
      body: Container(
          color: AppColors.white,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(height: 20),
            Row(children: [
              IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context, somethingChanged == true);
                },
              ),
              const Text(Constants.myProfile,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontSize: Fontsize.heading1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.bold)),
            ]),
            Container(
              color: AppColors.greyLight,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      decoration: Common.getBoxDecoration(
                          AppColors.white, 10.0, AppColors.greyLight2),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 50.0,
                                      height: 50.0,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.main,
                                      ),
                                      child: Image.asset(
                                          "assets/images/ic_profile_icon.png"),
                                    ),
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(user?.name ?? "GUEST",
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontSize: Fontsize.normal1,
                                                fontFamily: 'Ubuntu',
                                                fontWeight: FontWeight.normal)),
                                        Text(user?.mobileNumber ?? "-",
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontSize: Fontsize.normal1,
                                                fontFamily: 'Ubuntu',
                                                fontWeight: FontWeight.normal))
                                      ],
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  decoration: Common.getBoxDecoration(
                                      AppColors.white, 10.0, AppColors.white),
                                  child: Padding(
                                    padding: EdgeInsets.all(10.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: Text(formatedAddress ?? "",
                                                textAlign: TextAlign.left,
                                                maxLines: 2,
                                                style: const TextStyle(
                                                    fontSize: Fontsize.normal1,
                                                    fontFamily: 'Ubuntu',
                                                    fontWeight:
                                                        FontWeight.normal))),
                                        Visibility(
                                          visible: true,
                                          child: Container(
                                            decoration: Common.getBoxDecoration(
                                                AppColors.main.withOpacity(.6),
                                                20.0,
                                                AppColors.main.withOpacity(.6)),
                                            child: Padding(
                                              padding: EdgeInsets.all(10.0),
                                              child: InkWell(
                                                onTap: () async {
                                                  if (user!.address!
                                                          .flatNumber ==
                                                      null) {
                                                    WidgetsBinding.instance
                                                        .addPostFrameCallback((_) =>
                                                            Navigator.pushNamed(
                                                                context,
                                                                Routes
                                                                    .addressScreen));
                                                  } else {
                                                    var number = await getIt<
                                                            SharedPref>()
                                                        .getCustomerSupportNumber();
                                                    print("NUMBER ${number}");
                                                    await getIt<SharedPref>()
                                                        .getAddressChangeMessage()
                                                        .then((value) async {
                                                      await launch(
                                                          "https://wa.me/$number?text=${value}");
                                                    });
                                                  }

                                                  /* if(buttonText == Constants.change_small){
                                                      MixpanelController().delivery_address_change_clicked("");
    // Common.openWhatsApp(message: value);
                                                    }
                                                    else {
                                                      somethingChanged = await Navigator.of(context).pushNamed(Routes.addressScreen);
                                                      if(somethingChanged != null && somethingChanged == true){
                                                        setup();
                                                      }
                                                    }*/
                                                },
                                                child: Text(buttonText ?? "",
                                                    textAlign: TextAlign.left,
                                                    style: const TextStyle(
                                                        color: AppColors.white,
                                                        fontSize:
                                                            Fontsize.normal1,
                                                        fontFamily: 'Ubuntu',
                                                        fontWeight:
                                                            FontWeight.normal)),
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            card(membership),
            Expanded(
                child: Container(
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      child: Text(
                          !Platform.isAndroid ? Constants.deleteAccount : "",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              color: Colors.red,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.normal)),
                      onTap: () {
                        if (!Platform.isAndroid) {
                          MixpanelController().delete_account_clicked();
                          openLogoutBottomSheet(LogoutScreen(action: (value) {
                            if (value) {
                              logout();
                            }
                          }));
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      child: Row(
                        children: [
                          SizedBox(
                            width: 50,
                          ),
                          const Text(Constants.logout,
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                  fontSize: Fontsize.normal1,
                                  color: Colors.red,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                          Image.asset(
                            "assets/images/ic_logout.png",
                            width: 20,
                          ),
                        ],
                      ),
                      onTap: () {
                        openLogoutBottomSheet(LogoutScreen(action: (value) {
                          if (value) {
                            logout();
                          }
                        }));
                      },
                    ),
                  )
                ],
              ),
            ))
          ])),
    );
  }

  card(Membership? membership) {
    print("xxd: ${membership?.id}");
    print("xxd: ${membership?.expiresAt}");
    print("xxd: ${membership?.status}");
    var visible = false;
    if (membership?.status == Constants.active) {
      visible = true;
    }
    return Visibility(
        visible: visible,
        child: ActiveMembershipCard(
          membership: membership,
        ));
  }

  static getUser() async {
    User? user = await getIt<SharedPref>().getUser();
    return user;
  }

  static getMembership() async {
    Membership? address = await getIt<SharedPref>().getMembership();
    return address;
  }

  logout() async {
    // KommunicateHelper().logout();
    MixpanelController().logout_clicked();
    await getIt<SharedPref>().clearData();
    WidgetsBinding.instance.addPostFrameCallback((_) =>
        Navigator.pushNamedAndRemoveUntil(
            context, Routes.landingScreen, (route) => false));
  }

  openLogoutBottomSheet(LogoutScreen layout) {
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
