import 'dart:ffi';

import 'package:bakulfresh/di/di_module.dart';
import 'package:bakulfresh/ui/landing/landing_cubit.dart';
import 'package:bakulfresh/ui/login/otp_layout.dart';
import 'package:bakulfresh/ui/wallet/pay_option_layout.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/font_size.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:bakulfresh/utils/generic_button_go_to_cart.dart';
import 'package:flutter/material.dart';

import '../../utils/routes.dart';
import '../placeOrder/place_order_screen.dart';

class AddMoneyLayout extends StatefulWidget{
  final String amount;
  const AddMoneyLayout({super.key, required this.amount});

  @override
  State<StatefulWidget> createState() => _AddMoneyLayout();
}

class _AddMoneyLayout extends State<AddMoneyLayout>{

  final TextEditingController _controller_mobile = TextEditingController();
  final TextEditingController _controller_referral = TextEditingController();
  final bloc = getIt<LandingCubit>();

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);

    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Container(
          color: Colors.white,
          child: SafeArea(
            child: Padding(
              padding: mediaQueryData.viewInsets,
              child: SingleChildScrollView(
                child: Container(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height * 0.45,
                    ),
                    padding: new EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox( height: 10),
                        const Text(Constants.addMoney,
                            style: TextStyle(
                                fontSize: Fontsize.heading,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.bold)),
                        const SizedBox(width: 10, height: 10),
                        Container(
                          width: double.infinity,
                          decoration: Common.getBoxDecoration(
                              AppColors.mainLight2, 5.0,
                              AppColors.greyLight2),
                          child: PayOptionLayout(
                              usingForVegitablePurchase: false,
                              totalAmount: 100,
                              walletBalance: 50,
                              defaultRadio: PaymentRadioOption.payViaUpiCreditCartEtc,
                              onPaymentRadioChage: (radio){

                              }
                          ),
                        ),
                        const SizedBox(height: 20),
                        GenericButtonGoToCart(
                          leftString: "1 item | ₹0",
                          leftContainer: null,
                          right: Constants.goToCart,
                          onPressed: () {
                            //WidgetsBinding.instance.addPostFrameCallback((_) => Navigator.of(context).pushNamed(Routes.paymentStatus));
                          },
                          width: double.infinity,),
                        const SizedBox(height: 15),
                      ],
                    )
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


  getPaymentOptions() {
    return const Text("Pay Via Wallet (Balance - ₹50)",
        textAlign: TextAlign.left,
        style: TextStyle(
            fontSize: Fontsize.normal1,
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.normal)
    );
  }
}
