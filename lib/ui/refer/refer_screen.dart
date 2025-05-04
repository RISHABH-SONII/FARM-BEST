import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/dynamic_link_provider.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share/share.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../di/di_module.dart';
import '../../utils/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/shared_pref.dart';
import '../category/category_cubit.dart';
import '../category/category_state.dart';

class ReferScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ReferScreen();
}

class _ReferScreen extends State<ReferScreen> {
  String? referal;

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    referal = await getRefrealCode();
    setState(() {
      referal;
    });
  }

  getRefrealCode() async {
    return await getIt<SharedPref>().getReferalCode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Common.getCommonAppBar(),
      body: Container(
          color: AppColors.white,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
            SizedBox(height: 20),
            Row(children: [
              IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              const Text(Constants.referAfriend,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontSize: Fontsize.heading1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.bold)),
            ]),
            const SizedBox(
              height: 10,
            ),
            Expanded(
                child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: DefaultTextStyle.of(context).style,
                      children: const <TextSpan>[
                        TextSpan(
                            text: 'Refer your neighbour \n& earn ',
                            style: TextStyle(
                                decoration: TextDecoration.none,
                                color: Colors.black,
                                fontSize: Fontsize.heading,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.bold)),
                        TextSpan(
                            text: '₹ 100 cashback',
                            style: TextStyle(
                                decoration: TextDecoration.none,
                                color: AppColors.main,
                                fontSize: Fontsize.heading,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Expanded(
                      child: Container(
                      child: Stack(
                      children: [
                        Image.asset('assets/images/ic_refer_friend.png',
                            width: double.infinity, fit: BoxFit.cover),
                        Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Wrap(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    decoration:
                                        Common.getBoxDecorationWithShadow(
                                            AppColors.white,
                                            15.0,
                                            AppColors.white),
                                    child: Padding(
                                      padding:
                                          EdgeInsets.only(left: 20, right: 20),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          const Text(
                                              Constants.yourReferralCodeIs,
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                      FontWeight.normal)),
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          InkWell(
                                            child: Container(
                                              decoration:
                                                  Common.getBoxDecoration(
                                                      AppColors.greyLight,
                                                      10.0,
                                                      AppColors.greyLight),
                                              child: Common.getDottedBox(
                                                AppColors.main,
                                                10.0,
                                                AppColors.main,
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 5,
                                                      bottom: 5),
                                                  child: Container(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(referal ?? "",
                                                            textAlign:
                                                                TextAlign.left,
                                                            style: const TextStyle(
                                                                color: AppColors
                                                                    .grey,
                                                                fontSize:
                                                                    Fontsize
                                                                        .heading,
                                                                fontFamily:
                                                                    'Ubuntu',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold)),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        const Text(
                                                            Constants.tapToCopy,
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: AppColors
                                                                    .main,
                                                                fontSize: Fontsize
                                                                    .normal1_1,
                                                                fontFamily:
                                                                    'Ubuntu',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal)),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            onTap: () async {
                                              MixpanelController()
                                                  .referalCodeClick(
                                                      referal ?? "");
                                              await Clipboard.setData(
                                                  ClipboardData(
                                                      text: referal ?? ""));
                                              Common.showToast("Code copied");
                                            },
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Container(
                                            decoration: Common.getBoxDecoration(
                                                AppColors.main,
                                                20.0,
                                                AppColors.main),
                                            child: Padding(
                                              padding: const EdgeInsets.all(10),
                                              child: InkWell(
                                                  child: const Text(
                                                      Constants.shareAppLink,
                                                      textAlign: TextAlign.left,
                                                      style: TextStyle(
                                                          color:
                                                              AppColors.white,
                                                          fontSize:
                                                              Fontsize.normal1,
                                                          fontFamily: 'Ubuntu',
                                                          fontWeight:
                                                              FontWeight.w500)),
                                                  onTap: () {
                                                    _handleButtonClick();
                                                  }),
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Container(
                                            height: 1,
                                            color: AppColors.greyLight3,
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Image.asset(
                                              'assets/images/ic_refer_steps.png',
                                              width: double.infinity,
                                              fit: BoxFit.cover),
                                          Container(),
                                          const SizedBox(
                                            height: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )),
                      ],
                    ),
                  )),
                  const SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ))
          ])),
    );
  }

  share() async {
    if (referal != null) {
      var code = await createDynamicLink(referal!);
      print("reflink ${code}");
      var url =
          "Get Rs 100 off on FarmBest monthly membership! Use my referral code $referal and enjoy top quality vegetables & fruits daily. I've been using it and highly recommend it. Don't miss out on this amazing offer!. $code";
          //"Get Rs 50 off on Bakul Fresh monthly membership! Use my referral code $referal and enjoy top quality vegetables daily for just Rs 299/month. I've been using it and highly recommend it. Don't miss out on this amazing offer!. $code";
      //code.toString();
      MixpanelController().referral_code_share(referal ?? "", url);
      Share.share(url);
    } else {
      Common.showToast("Referal code not found");
    }
  }

  createDynamicLink(String referalCode) async {
    var url = DynamicLinkProvider().createReferalLink(referalCode);
    return url;
  }
  _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }}
  var isButtonEnabled = true;
  void _handleButtonClick() {
    if (isButtonEnabled) {
      setState(() {
        isButtonEnabled = false;
      });

      Future.delayed(Duration(seconds: 2), () {
        setState(() {
          isButtonEnabled = true;
        });
      });

      const url = "https://play.google.com/store/apps/details?id=com.farmsbest&pcampaignid=web_share";
      Share.share('$url Get Rs 100 off on FarmBest Use my referral code $referal and enjoy top quality vegetables & fruits daily. I\'ve been using it and highly recommend it. Don\'t miss out on this amazing offer!.');

    }
  }

}
