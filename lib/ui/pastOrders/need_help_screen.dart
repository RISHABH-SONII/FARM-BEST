import 'dart:ffi';

import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/font_size.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../di/di_module.dart';
import '../../utils/shared_pref.dart';

class NeedHelpScreen extends StatefulWidget{
  final String orderId;
  const NeedHelpScreen({super.key, required this.orderId});

  @override
  State<StatefulWidget> createState() => _NeedHelpScreen();
}

class _NeedHelpScreen extends State<NeedHelpScreen>{

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);

    return Padding(
      padding: mediaQueryData.viewInsets,
      child: SingleChildScrollView(
        child: Container(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height * 0.55,
            ),
            padding: new EdgeInsets.all(16.0),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 17,),
                  Text("Need Help for Order #${widget.orderId}",
                    style: const TextStyle(
                        fontSize: Fontsize.heading1,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.w600)),
                  SizedBox(height: 17,),
                  const Text(
                      Constants.sorryForTheInconvenienceCaused,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          color: AppColors.grey,
                          fontWeight: FontWeight.normal)),
                  SizedBox(height: 17,),
                  InkWell(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10),
                      decoration: Common.getBoxDecoration(AppColors.mainLight2, 20.0, AppColors.mainLight2),
                      child: Text(Constants.qualityIssueOfDeliveredOrder.toUpperCase().toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              color: AppColors.main,
                              fontWeight: FontWeight.w500)),
                    ),
                    onTap: () async {
                      MixpanelController().order_need_help(widget.orderId, Constants.qualityIssueOfDeliveredOrder);
                      Common.getCustomMessage(Constants.qualityIssueOfDeliveredOrder, widget.orderId).then((value){
                        Common.openWhatsApp(
                            message: value
                        );
                        Navigator.pop(context);
                      });
                    },
                  ),
                  SizedBox(height: 17,),
                  InkWell(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10),
                      decoration: Common.getBoxDecoration(AppColors.mainLight2, 20.0, AppColors.mainLight2),
                      child: Text(Constants.weightIssueInDeliveredOrder.toUpperCase().toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              color: AppColors.main,
                              fontWeight: FontWeight.w500)),
                    ),
                    onTap: (){
                      MixpanelController().order_need_help(widget.orderId, Constants.weightIssueInDeliveredOrder);
                      Common.getCustomMessage(Constants.weightIssueInDeliveredOrder, widget.orderId).then((value){
                        Common.openWhatsApp(
                            message: value
                        );
                        Navigator.pop(context);
                      });
                    },
                  ),
                  SizedBox(height: 17,),
                  InkWell(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10),
                      decoration: Common.getBoxDecoration(AppColors.mainLight2, 20.0, AppColors.mainLight2),
                      child: Text(Constants.gotDifferentItems.toUpperCase().toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              color: AppColors.main,
                              fontWeight: FontWeight.w500)),
                    ),
                    onTap: (){
                      MixpanelController().order_need_help(widget.orderId, Constants.gotDifferentItems);
                      Common.getCustomMessage(Constants.gotDifferentItems, widget.orderId).then((value){
                        Common.openWhatsApp(
                            message: value
                        );
                        Navigator.pop(context);
                      });
                    },
                  ),
                  SizedBox(height: 17,),
                  InkWell(
                    child:Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10),
                      decoration: Common.getBoxDecoration(AppColors.mainLight2, 20.0, AppColors.mainLight2),
                      child: Text(Constants.anyOtherHelp.toUpperCase().toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              color: AppColors.main,
                              fontWeight: FontWeight.w500)),
                    ),
                    onTap: (){
                      MixpanelController().order_need_help(widget.orderId, Constants.anyOtherHelp);
                      Common.getCustomMessage(Constants.anyOtherHelp, widget.orderId).then((value){
                        Common.openWhatsApp(
                            message: value
                        );
                        Navigator.pop(context);
                      });
                    },
                  ),
                ],
              ),
            )
        ),
      ),
    );
  }



}
