
import 'package:bakulfresh/utils/constants.dart';
import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/font_size.dart';
import '../placeOrder/place_order_screen.dart';

enum PaymentRadioOption { payViaWallet, payViaUpiCreditCartEtc }

class PayOptionLayout extends StatefulWidget{
  final bool usingForVegitablePurchase;
  final int totalAmount;
  final int walletBalance;
  final PaymentRadioOption? defaultRadio;
  final ValueChanged<PaymentRadioOption>? onPaymentRadioChage;
  const PayOptionLayout({super.key, required this.usingForVegitablePurchase, required this.totalAmount, required this.walletBalance, this.onPaymentRadioChage, this.defaultRadio});

  @override
  State<StatefulWidget> createState() => _PayOptionLayout();
}

class _PayOptionLayout extends State<PayOptionLayout>{

  PaymentRadioOption? localRadioValue;

  @override
  void initState() {
    super.initState();
    localRadioValue = widget.defaultRadio;
  }

  @override
  Widget build(BuildContext context) {

    final MediaQueryData mediaQueryData = MediaQuery.of(context);

    return Padding(
      padding: mediaQueryData.viewInsets,
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          decoration: Common.getBoxDecoration(AppColors.mainLight2, 5.0, AppColors.greyLight2),
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10,),
                Text(getTitle(),
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                        fontSize: Fontsize.heading1,
                        fontFamily: 'Ubuntu',
                        color: AppColors.main,
                        fontWeight: FontWeight
                            .normal)),
                const SizedBox(height: 20,),
                Container(
                    decoration: Common
                        .getBoxDecoration(
                        AppColors.white, 5.0,
                        AppColors.white),
                    child: ListTile(
                      title: getPaymentOptions(PaymentRadioOption.payViaWallet),
                      leading: Radio<PaymentRadioOption>(
                        value: PaymentRadioOption.payViaWallet,
                        groupValue: localRadioValue,
                        fillColor: MaterialStateProperty.all<Color>(AppColors.main),
                        onChanged: (PaymentRadioOption? value) {
                          setState(() {
                            if(widget.onPaymentRadioChage != null && value != null) {
                              widget.onPaymentRadioChage!(value);
                              localRadioValue = value;
                            }
                          });
                        },
                      ),
                    )
                ),
                const SizedBox(height: 10,),
                Container(
                    decoration: Common.getBoxDecoration(AppColors.white, 5.0, AppColors.white),
                    child: ListTile(
                      title: getPaymentOptions(PaymentRadioOption.payViaUpiCreditCartEtc),
                      leading: Radio<PaymentRadioOption>(
                        value: PaymentRadioOption.payViaUpiCreditCartEtc,
                        groupValue: localRadioValue,
                        fillColor: MaterialStateProperty.all<Color>(AppColors.main),
                        onChanged: (PaymentRadioOption? value) {
                          setState(() {
                            if(widget.onPaymentRadioChage != null && value != null) {
                              widget.onPaymentRadioChage!(value);
                              localRadioValue = value;
                            }
                          });
                        },
                      ),
                    )
                ),
                const SizedBox(height: 10,),
                getRemaningAmountText(),
                const SizedBox(
                  height: 10,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }


  getPaymentOptions(PaymentRadioOption singingCharacter) {
    if(singingCharacter == PaymentRadioOption.payViaWallet) {
      return Text("Pay Via Wallet (Balance - ₹${widget.walletBalance})",
          textAlign: TextAlign.left,
          style: const TextStyle(
              fontSize: Fontsize.normal1,
              fontFamily: 'Ubuntu',
              fontWeight: FontWeight.normal)
      );
    } else {
      return const Text(Constants.payViaUpi,
          textAlign: TextAlign.left,
          style: TextStyle(
              fontSize: Fontsize.normal1,
              fontFamily: 'Ubuntu',
              fontWeight: FontWeight.normal)
      );
    }
  }

  String getTitle() {
    if(widget.usingForVegitablePurchase) {
      return "Payable amount : ₹${widget.totalAmount}";
    } else {
      return "₹${widget.totalAmount}";
    }
  }

  getRemaningAmountText() {
    if(widget.usingForVegitablePurchase){
      var remaning = widget.totalAmount;// - widget.walletBalance;
      /*if(localRadioValue == PaymentRadioOption.payViaUpiCreditCartEtc){
        remaning = widget.totalAmount;
      } else {
        remaning = widget.totalAmount - widget.walletBalance;
      }*/
      return Center(
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(
              fontSize: Fontsize.normal1,
              color: AppColors.grey,
            ),
            children: <TextSpan>[
              const TextSpan(text: 'Balance amount '),
              TextSpan(text: '₹$remaning to be paid',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      );
    } else {
      return Container();
    }
  }



}
