import 'package:bakulfresh/ui/category/category_state.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/generic_button_white.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../di/di_module.dart';
import '../../utils/font_size.dart';
import '../../utils/routes.dart';

class PaymentStatusScreen extends StatefulWidget {
  final String? deliveryDate;
  final String status;
  final String orderId;
  final ValueChanged<bool> okGotIt;
  const PaymentStatusScreen({super.key, this.deliveryDate, required this.status, required this.orderId, required this.okGotIt});

  @override
  State<StatefulWidget> createState() => _PaymentStatusScreen();
}

class _PaymentStatusScreen extends State<PaymentStatusScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.transparent1,
      child: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            color: AppColors.greyLight,
          ),
          height: MediaQuery.of(context).size.height * 0.59,
          child: Center(
            child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: provideBody(widget.status),
                )),
          ),
        ),
      ),
    );
  }

  provideBody(String status) {
    switch (status) {
      case Constants.paymentProcessing:
        {
          return template(
            "Payment Status Pending!!!",
            "We have not yet received the payment status of your last payment. If you've already paid, please wait for our SMS confirmation. If payment was not completed by you then we will add the items again to your cart in 15 mins then you can make the payment again.",
            "Transaction ID:${widget.orderId}",
            "Close", (){
            widget.okGotIt(true);
          }, false,
            'assets/images/ic_status_pending.png'
          );
        }
      case Constants.paymentSuccessfull:
        {
          return template(
              "Payment done successfully",
              "We have loaded money to your wallet ",
              "Transaction ID:${widget.orderId}",
              "Close", (){
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.mainScreen,
                  (route) => false,
            );              }
              , true,
              'assets/images/ic_status_done.png'
          );
        }
      case Constants.membershipPurchasedSuccefull:
        {
          return template(
              "Membership purchased successfully",
              "Congratulations, your Bakul Membership is now active Now you can order your daily vegetables. Thanks ",
              "Order ID:${widget.orderId}",
              "OK GOT IT", (){
                widget.okGotIt(true);
              /*Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.mainScreen,
                    (route) => false,
              ); */}
              , true,
              'assets/images/ic_status_done.png'
          );
        }
      case Constants.orderPlacedSuccessfull:
        {
          return template(
              "Order Placed successfully",
              "Your Order has been confirmed \nand it will be delivered to you on ${widget.deliveryDate} morning",
              "Order ID:${widget.orderId}",
              "OK GOT IT", (){
                widget.okGotIt(true);
                /*Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.mainScreen,
                      (route) => false,
                );*/              }
              , true,
              'assets/images/ic_status_done.png'
          );
        }
      case Constants.paymentFailed:
        {
          return template(
              "Payment Failed",
              "We couldn’t process the payment please retry again",
              "-",
              "Retry", (){
                widget.okGotIt(true);
            //Navigator.pop(context);
              }
              , false,
              'assets/images/ic_status_failed.png'
          );
        }
      case Constants.paymentCash:
        {
          return template(
              "Cash will be collected tomorrow by our executive",
              "Once we receive the cash you can see the wallet balance ",
              "Transaction ID:${widget.orderId}",
              "Close", (){
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.mainScreen,
                  (route) => false,
            );              }
              , false,
              'assets/images/ic_status_done.png'
          );
        }
    }
  }

  template(String maintext, String desc, String transactionId,
      String buttonText, VoidCallback callback, bool addDoneLottie, String iconImage) {

    var containerDone = Container(
      child: Center(
        child: Lottie.asset(
          'assets/lottie/done.json', // Replace with your Lottie animation file path
          width: 120,
          height: 120,
        ),
      ),
    );

    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: 10,
          ),
          Visibility(
            visible: !addDoneLottie,
            child: Image.asset(iconImage),
          ),
          Visibility(
            visible: addDoneLottie,
            child: containerDone,
          ),
          const SizedBox(
            height: 10,
          ),
          Text(maintext,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black,
                  fontSize: Fontsize.heading,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.bold)),
          const SizedBox(
            height: 10,
          ),
          Container(
            padding: EdgeInsets.all(10),
              child: Text(desc,
                  textAlign: TextAlign.center,
                  softWrap: true,
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: Fontsize.normal1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.normal))
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
              padding: EdgeInsets.all(10),
              child: Text(transactionId,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: Fontsize.normal1_1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.normal)),
          ),
          const SizedBox(
            height: 10,
          ),
          GenericButtonWhite(text: buttonText, onPressed: callback, width: null)
        ],
      ),
    );
  }
}

class PaymentStatusArguments{
  final String status;
  final String orderId;
  PaymentStatusArguments(this.status, this.orderId);
}