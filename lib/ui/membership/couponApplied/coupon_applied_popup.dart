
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
import '../../../utils/generic_button_white.dart';


class CouponAppliedPopup extends StatefulWidget{
  final Coupon? coupon;
  final VoidCallback onClicked;
  const CouponAppliedPopup({
    super.key, required this.coupon, required this.onClicked,
  });

  @override
  State<StatefulWidget> createState() => _CouponAppliedPopup();
}

class _CouponAppliedPopup extends State<CouponAppliedPopup>{

  @override
  Widget build(BuildContext context) {

    return Wrap(
        children: [
          Container(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    const SizedBox(height: 20,),
                    const Text( Constants.couponAppliedSuccessfully,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: Fontsize.heading1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 20,),
                    getMessage(widget.coupon),
                    Container(
                      padding: const EdgeInsets.only(left: 30, right: 30),
                      child: getSubMessage(widget.coupon),
                    ),
                    const SizedBox(height: 20,),
                    GenericButtonWhite(
                      text: Constants.OkGotIt,
                      onPressed: (){
                        widget.onClicked();
                        Navigator.pop(context);
                      },
                      width: null,
                    ),
                    const SizedBox(height: 55,),
                  ],
                ),
              )
          ),
        ]
    );
  }

  getMessage(Coupon? coupon){
    return Text("${coupon?.code} Applied",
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
