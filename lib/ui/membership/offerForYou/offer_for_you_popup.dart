
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../model/packages/packages_response.dart';
import '../../../model/supplyChain/cart_list_response.dart';
import '../../../model/supplyChain/promotion_request.dart';
import '../../../utils/common.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../../../utils/generic_button.dart';
import '../../../utils/generic_button_white.dart';
import '../membership_card.dart';
import 'offer_for_you_card.dart';


class OfferForYouPopup extends StatefulWidget{
  final Coupon? coupon;
  final Plans? plans;
  final MembershipCard? membershipCard;
  final VoidCallback onQuaterlyClicked;
  final VoidCallback onMonthlyClicked;
  const OfferForYouPopup({
    super.key, required this.coupon, this.membershipCard, this.plans, required this.onQuaterlyClicked, required this.onMonthlyClicked,
  });

  @override
  State<StatefulWidget> createState() => _OfferForYouPopup();
}

class _OfferForYouPopup extends State<OfferForYouPopup>{

  final TextEditingController _textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
            width: double.infinity,
            color: AppColors.transparent1,
            child: SafeArea(
              child: Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    color: AppColors.white,
                  ),
                  child: Container(
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              children: [
                                Row(children: [
                                  IconButton(
                                    icon: Icon(Icons.arrow_back),
                                    onPressed: () {
                                      //Navigator.pop(context, somethingChanged == true);
                                    },
                                  ),
                                  const Text(Constants.offerForYou,
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: Fontsize.normal,
                                          fontFamily: 'Ubuntu',
                                          fontWeight: FontWeight.bold)),
                                ]),
                                OfferForYouCard(
                                  borderColor: Colors.black,
                                  upperViewColor: AppColors.white,
                                  packagesData: widget.plans,
                                  showPrice: true,
                                ),
                                const SizedBox(height: 10,),
                                const Text("Get 1 month (30 days) free when you opt for quarterly package  ",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: Fontsize.normal,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.bold)),
                                const Text("+ \nget instant 100% reward cashback*",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: Fontsize.normal1_1,
                                        decorationColor: AppColors.greenLight5,
                                        color: AppColors.greenLight5,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.normal)),
                                const SizedBox(height: 10,),
                              ],
                            ),
                          ),
                          widget.membershipCard??Container(),
                          Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              children: [
                                const SizedBox(height: 10,),
                                GenericButton(
                                  text: "Yes, I want to opt-in for quarterly package",
                                  onPressed: (){
                                    widget.onQuaterlyClicked();
                                  },
                                  width: double.infinity,
                                  enable: true,
                                  fontSize: Fontsize.normal1_1,
                                ),
                                const SizedBox(height: 10,),
                                InkWell(
                                  child: const Text("No, I want to buy monthly package for now ",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: Fontsize.normal1_1,
                                          decoration: TextDecoration.underline,
                                          decorationColor: Colors.red,
                                          color: Colors.red,
                                          fontFamily: 'Ubuntu',
                                          fontWeight: FontWeight.normal)),
                                  onTap: (){
                                    widget.onMonthlyClicked();
                                  },
                                ),
                                const SizedBox(height: 10,),
                              ],
                            ),
                          )
                        ],
                      )
                  )
              ),
            )
        )
      ],
    );
  }

  getMessage(Coupon? coupon){
    return Text("${coupon?.code} Appliedxxxx",
      textAlign: TextAlign.center,
      style: const TextStyle(
          decoration: TextDecoration.none,
          color: AppColors.main,
          fontSize: Fontsize.normal,
          fontFamily: 'Ubuntu',
          fontWeight: FontWeight.normal),
    );
  }

  getSubMessage(Coupon? coupon){
    return Text("Great news!! you have saved ${coupon?.text}",
      textAlign: TextAlign.center,
      style: const TextStyle(
          decoration: TextDecoration.none,
          color: AppColors.grey,
          fontSize: Fontsize.normal,
          fontFamily: 'Ubuntu',
          fontWeight: FontWeight.normal),
    );
  }

}
