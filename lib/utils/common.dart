import 'dart:ffi';
import 'dart:math';
import 'dart:io';

import 'package:bakulfresh/model/packages/new_package_response.dart';
import 'package:bakulfresh/ui/main/main_screen.dart';
import 'package:bakulfresh/utils/nav_key.dart';
import 'package:bakulfresh/utils/shared_pref.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../di/di_module.dart';
import '../model/categoriesAndProducts/categories_and_products_response.dart';
import '../model/login/verifyOtp_response.dart';
import 'app_colors.dart';
import 'constants.dart';
import 'font_size.dart';
import 'lottie_loader_overlay.dart';
import 'mixpanel_controller.dart';

class Common {
  static String getEventID() {
    var uuid = const Uuid();
    var timeStampInMS = DateTime.now().millisecondsSinceEpoch;
    var threeDigitRandomNumber = getThreeDigitRandomNumber();

    return uuid.v1().toString() +
        "_" +
        timeStampInMS.toString() +
        "_" +
        threeDigitRandomNumber.toString();
  }

  static String getSessionID() {
    var uuid = const Uuid();
    var timeStampInMS = DateTime.now().millisecondsSinceEpoch;
    var threeDigitRandomNumber = getThreeDigitRandomNumber();

    return uuid.v1().toString() +
        "_" +
        timeStampInMS.toString() +
        "_" +
        threeDigitRandomNumber.toString();
  }

  static int getThreeDigitRandomNumber() {
    var min = 100;
    var max = 1000;
    Random random = Random();

    var randomNumber = min + random.nextInt(max - min);
    return randomNumber;
  }

  static getToken() async {
    VerifyOtpResponse? result = await getIt<SharedPref>().getSessionToken();
    return result!.data.accessToken;
  }

  static showLoader() {
    if (NavKey.navKey.currentContext != null) {
      NavKey.navKey.currentContext!.loaderOverlay.show(
        widget: LottieLoaderOverlay(),
      );
    }
  }

  static hideLoader() {
    if (NavKey.navKey.currentContext != null) {
      NavKey.navKey.currentContext!.loaderOverlay.hide();
    }
  }

  static showToast(String msg, {bool isSuccess = true}) {
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: WidgetsBinding.instance.window.viewInsets.bottom > 0.0
            ? ToastGravity.CENTER
            : ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: isSuccess ? Colors.black : Colors.orange,
        textColor: Colors.white,
        fontSize: Fontsize.normal1);
  }

  static showLongToastWithColor(String msg, {bool isSuccess = true}) {
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_LONG,
        gravity: WidgetsBinding.instance.window.viewInsets.bottom > 0.0
            ? ToastGravity.CENTER
            : ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: isSuccess ? AppColors.mainLight2 : Colors.orange,
        textColor: AppColors.main,
        fontSize: 16.0);
  }

  static bool closeKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
    return true;
  }

  static getBoxDecorationWithShadow(color, radius, borderColor) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: color,
        border: Border.all(
          color: borderColor,
          width: 1.0,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.greyLight1,
            blurRadius: 50,
            offset: Offset(1, 8), // Shadow position
          ),
        ]);
  }

  static getBoxDecoration(color, radius, borderColor) {
    return BoxDecoration(
      boxShadow: const [
        BoxShadow(
          color: Color(0x40000000),
          blurRadius: 1.0,
          spreadRadius: 0.0,
          offset: Offset(0, 0),
        ),
      ],
      borderRadius: BorderRadius.circular(radius),
      color: color,
      border: Border.all(
        color: borderColor,
        width: 1.0,
      ),
    );
  }

  static getDottedBox(color, radius, borderColor, childx) {
    return DottedBorder(
      padding: const EdgeInsets.all(10),
      borderType: BorderType.RRect,
      radius: Radius.circular(radius),
      dashPattern: [2, 1],
      color: color,
      strokeWidth: 1,
      child: childx,
    );
  }

  static textStyle(double? fontsize, Color? color, FontWeight? fontweight) {
    return TextStyle(
        fontSize: fontsize,
        fontFamily: 'Ubuntu',
        color: color,
        fontWeight: fontweight);
  }

  static Container outlinedTextField(context, label, textFormField) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white),
      padding: new EdgeInsets.symmetric(horizontal: 5.0, vertical: 7.0),
      child: Padding(
        padding: EdgeInsets.zero,
        child: Stack(
          children: <Widget>[
            Container(margin: EdgeInsets.only(top: 10), child: textFormField),
            Positioned(
              left: 10,
              top: 3,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3),
                color: Colors.white,
                child: Text(label),
              ),
            )
          ],
        ),
      ),
      /**/
    );
  }

  static ListView getPoints(double? fontSize, Points? points) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: Axis.horizontal,
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.only(right: 0),
          width: MediaQuery.of(context).size.width / 3.4,
          //child: Center(
          child: Row(
            children: [
              Image.asset('assets/images/ic_member_tick.png',
                  width: 25, height: 30),
              Flexible(
                  child: Text(
                index == 0
                    ? points?.one ?? ""
                    : index == 1
                        ? points?.two ?? ""
                        : points?.three ?? "",
                style: TextStyle(
                  color: AppColors.grey,
                  fontFamily: 'Ubuntu',
                  fontSize: fontSize,
                ),
              ))
            ],
          ),
        );
        //);
      },
    );
  }

  static textForButton(String? itemVar, String? totalMarketPriceVar,
      String? totalPriceVar, bool keepOptionalPayString) {
    var leftText = "";
    if (keepOptionalPayString) {
      leftText = "Pay | ";
    } else {
      leftText = "$itemVar items | ";
    }
    var itemcount = Text(leftText,
        style: const TextStyle(
            color: AppColors.white,
            fontSize: Fontsize.normal1,
            fontWeight: FontWeight.normal,
            fontFamily: 'Ubuntu'));
    var marketprice = Text("₹$totalMarketPriceVar ",
        style: const TextStyle(
            decoration: TextDecoration.lineThrough,
            color: AppColors.white,
            fontSize: Fontsize.normal1,
            fontWeight: FontWeight.normal,
            fontFamily: 'Ubuntu'));
    var totalPrice = Text("₹$totalPriceVar",
        style: const TextStyle(
            color: AppColors.white,
            fontSize: Fontsize.normal1,
            fontWeight: FontWeight.normal,
            fontFamily: 'Ubuntu'));
    return Container(
      child: Row(
        children: [itemcount, marketprice, totalPrice],
      ),
    );
  }

  static openWhatsApp({String? message}) async {
    var phoneNumber =
        await getIt<SharedPref>().getCustomerSupportNumber(); //"8847832611";
    var encodedMessage =
        Uri.encodeComponent(message ?? ''); // Encode the message if provided
    var androidUrl = "whatsapp://send?phone=$phoneNumber&text=$encodedMessage";
    var iosUrl = "https://wa.me/$phoneNumber/?text=$encodedMessage";
    try {
      if (Platform.isIOS) {
        await launchUrl(Uri.parse(iosUrl));
      } else {
        await launchUrl(Uri.parse(androidUrl));
      }
    } on Exception {
      Common.showToast("Whatsapp not found");
    }
  }

  static getTimeFromTimestamp(int? timestamp) {
    try {
      if (timestamp != null) {
        DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
        String formattedDate = DateFormat('dd MMM yyyy').format(date);
        return formattedDate.toString();
      } else {
        return "-";
      }
    } catch (e) {
      return "-";
    }
  }

  static getCommonAppBar() {
    return AppBar(
      backgroundColor: Colors.white, // Set the background color
      toolbarHeight: 0,
      elevation: 0.0,
    );
  }

  getWeight(Products? products) {
    var weight = "";
    var maxWeight = products?.maxWeight;
    var minWeight = products?.minWeight;

    if (maxWeight != null) {
      if (minWeight != null && minWeight != 0) {
        weight = "${minWeight}-${maxWeight} ${products?.maxWeightUnit}";
      } else {
        weight = "${products?.maxWeight} ${products?.maxWeightUnit}";
      }
    }
    return weight;
  }

  static Future<String> getCustomMessage(String msg, String orderId) async {
    var message = await getIt<SharedPref>().getCustomerSupportMessage();
    return "$message. - $msg for Order Id: $orderId";
  }

  static whiteOutlineStyle1() {
    return ButtonStyle(
      // Customize the button style here
      backgroundColor: MaterialStateProperty.all<Color>(AppColors.white),
      textStyle: MaterialStateProperty.all<TextStyle>(
        TextStyle(fontSize: 18, color: AppColors.white),
      ),
      padding: MaterialStateProperty.all<EdgeInsets>(
        EdgeInsets.symmetric(horizontal: 05, vertical: 2),
      ),
      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      side: MaterialStateProperty.all(BorderSide(
        color: AppColors.main,
        width: 1.5,
      )),
    );
  }

  static whiteOutlineStyle() {
    return ButtonStyle(
      // Customize the button style here
      backgroundColor:
          MaterialStateProperty.all<Color>(AppColors.main.withOpacity(.6)),
      textStyle: MaterialStateProperty.all<TextStyle>(
        TextStyle(fontSize: 18, color: AppColors.main),
      ),
      padding: MaterialStateProperty.all<EdgeInsets>(
        EdgeInsets.symmetric(horizontal: 05, vertical: 2),
      ),
      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          side: BorderSide(color: AppColors.main.withOpacity(.6)),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
        ),
      ),
      side: MaterialStateProperty.all(BorderSide(
        color: AppColors.main.withOpacity(.6),
        width: 1.5,
      )),
    );
  }

  static rewardsCoin(double? price) {
    return Visibility(
        visible: price != null ? true : false,
        child: Row(children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                  bottomLeft: Radius.circular(0),
                  bottomRight: Radius.circular(0),
                ),
                color: AppColors.green,
                border: Border.all(
                  color: AppColors.green,
                  width: 1.0,
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('₹${price}',
                      textAlign: TextAlign.start,
                      style: const TextStyle(
                          letterSpacing: 0.00005,
                          fontSize: Fontsize.normal1_1,
                          fontFamily: 'Ubuntu',
                          color: AppColors.white,
                          fontWeight: FontWeight.w500)),
                  const Flexible(
                      child: Text(' ${Constants.withRewardsCoin}',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              letterSpacing: 0.00005,
                              fontSize: Fontsize.normal3_1,
                              fontFamily: 'Ubuntu',
                              color: AppColors.white,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w400))),
                ],
              ),
            ),
          )
        ]));
  }
}
