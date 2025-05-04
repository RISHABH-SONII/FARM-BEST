import 'dart:io';

import 'package:bakulfresh/ui/helpAndSupport/help_state.dart';
import 'package:bakulfresh/ui/pastOrders/my_order_state.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../di/di_module.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/generic_button.dart';
import '../../utils/kommunicateHelper.dart';
import '../../utils/shared_pref.dart';
import '../pastOrders/my_orders_card.dart';
import 'help_cubit.dart';

class HelpScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HelpScreen();
}

class _HelpScreen extends State<HelpScreen> {
  final bloc = getIt<HelpCubit>();

  @override
  void initState() {
    super.initState();
    bloc.getFaq();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: BlocProvider<HelpCubit>.value(
            value: getIt<HelpCubit>(),
            child: Scaffold(
              appBar: Common.getCommonAppBar(),
              body: BlocBuilder<HelpCubit, HelpState>(
                  builder: (context, state) {
                    if(state is SuccessHelp){
                      return Container(
                        color: AppColors.white,
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 20),
                              Row(children: [
                                IconButton(
                                  icon: Icon(Icons.arrow_back),
                                  color: Colors.black,
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                                const Text(Constants.helpandSupport,
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                        fontSize: Fontsize.heading1,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.bold)),
                              ]),
                              Expanded(
                                  child: Container(
                                    margin: EdgeInsets.all(10),
                                    padding: EdgeInsets.all(10),
                                    decoration: Common.getBoxDecoration(AppColors.greyLight5, 10.0, AppColors.greyLight5),
                                    child: SingleChildScrollView(
                                      child: Container(child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(Constants.faqs,
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  fontSize: Fontsize.heading1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight: FontWeight.bold)),
                                          Container(
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              physics: NeverScrollableScrollPhysics(),
                                              itemCount: state.helpResponse.data?.length,
                                              itemBuilder: (context, index) {
                                                return GestureDetector(
                                                  onTap: () {

                                                  },
                                                  child: Container(
                                                    padding: EdgeInsets.all(10),
                                                    margin: EdgeInsets.only(top: 10, bottom: 10),
                                                    decoration: Common.getBoxDecoration(AppColors.white, 10.0, AppColors.white),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(state.helpResponse.data![index].title??"",
                                                            textAlign: TextAlign.left,
                                                            style: const TextStyle(
                                                                color: AppColors.main,
                                                                fontSize: Fontsize.normal1,
                                                                fontFamily: 'Ubuntu',
                                                                fontWeight: FontWeight.w800)),
                                                        SizedBox(height: 10,),
                                                        Text(state.helpResponse.data![index].body??""
                                                            ,textAlign: TextAlign.left,
                                                            style: const TextStyle(
                                                                height: 1.3,
                                                                color: AppColors.grey,
                                                                fontSize: Fontsize.normal1,
                                                                fontFamily: 'Ubuntu',
                                                                fontWeight: FontWeight.normal))
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          )
                                        ],
                                      ),
                                      ),
                                    ),
                                  )
                              ),
                              Container(
                                padding: EdgeInsets.all(10),
                                child: GenericButton(
                                  text: Constants.contactSupport,
                                  onPressed: () async {
                                    var phoneNumber = await getIt<SharedPref>().getCustomerSupportNumber();
                                    var message = await getIt<SharedPref>().getCustomerSupportMessage();
                                    MixpanelController().help_support_clicked(phoneNumber.toString(), message??"");
                                    /*Common.openWhatsApp(
                                      message: message
                                    );*/
                                   var reason = SadReason.GeneralQueries;
                                    _getCameraPermission(reason, null, null);
                                  },
                                  width: double.infinity,
                                  enable: true,
                                ),
                              ),
                            ]),
                      );
                    }
                    return Container();
                  }),
            )),
      ),
    );
  }


  Future<void> _getCameraPermission(SadReason sadReason, String? itemId, String? orderId) async {
    if (Platform.isIOS) {
      // launch(sadReason, itemId, orderId);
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
    } else {
      if (await Permission.camera.request().isGranted) {
        // launch(sadReason, itemId, orderId);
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
      } else {
        Common.showToast("Camera permission required");
      }
    }
  }

  // launch(SadReason sadReason, String? itemId, String? orderId){
  //   //KommunicateHelper().startChat(sadReason, null);
  //   // Navigator.pop(context);
  //
  // }
}
