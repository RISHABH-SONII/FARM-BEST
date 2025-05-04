import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/generic_button_white.dart';

class WelcomeBonus extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _WelcomeBonus();
}

class _WelcomeBonus extends State<WelcomeBonus> {
  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);

    return Container(
      color: AppColors.transparent1,
      child: SafeArea(
        child: Padding(
            padding: mediaQueryData.viewInsets,
            child: SingleChildScrollView(
                child: Container(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery
                          .of(context)
                          .size
                          .height * 0.5,
                    ),
                    padding: new EdgeInsets.all(16.0),

                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListView(
                            shrinkWrap: true,
                            children:  [
                              Image.asset(
                                  'assets/images/ic_welcome_bonus.png',
                                  width: 100,
                                  height: 100
                              ),
                              const Center(
                                child: Text(Constants.welcomeBonusOf,
                                    style: TextStyle(
                                        fontSize: Fontsize.heading,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.bold)
                                ),
                              ),
                              const SizedBox(width: 10, height: 15),
                              const Center(
                                child: Text("₹50",
                                    style: TextStyle(
                                        fontSize: Fontsize.heading,
                                        color: AppColors.main,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 10, height: 15),
                              const Center(
                                child: Text(Constants.isCreditedTo,
                                    style: TextStyle(
                                        fontSize: Fontsize.heading,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.bold)),
                              ),
                              const ListTile(
                                  title: Center(
                                    child: Text(Constants.youCanUseThisAmount,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: Fontsize.normal,
                                            color: AppColors.grey,
                                            fontFamily: 'Ubuntu',
                                            fontWeight: FontWeight.normal)),
                                  )
                              ),
                              const SizedBox(width: 10, height: 15),
                            ],
                          ),
                          GenericButtonWhite(
                            text: Constants.OkGotIt,
                            onPressed: (){
                              Navigator.pop(context);
                            },
                            width: null,
                          ),
                        ]
                    )
                )
            )
        ),
      ),
    );
  }
}
