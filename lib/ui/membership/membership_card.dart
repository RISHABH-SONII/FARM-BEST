
import 'package:bakulfresh/model/packages/new_package_response.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/packages/package_coupon_apply_request.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/font_size.dart';
import 'couponApplied/coupon_applied_popup.dart';

class MembershipCard extends StatefulWidget{
  Color borderColor;
  final Color upperViewColor;
  final BothPackage? bothPackage;
  final Coupon? coupon;
  final Plans? plans;
  bool applyOrRemoveOption = false;
  ValueChanged<PackageCouponApplyRequest>? onRemoved;
  ValueChanged<PackageCouponApplyRequest>? onApply;
  final String? couponAppliedOnPlanId;

  MembershipCard({
    required this.borderColor,
    required this.upperViewColor,
    required this.bothPackage,
    required this.applyOrRemoveOption,
    required this.onRemoved,
    required this.coupon,
    required this.onApply,
    required this.couponAppliedOnPlanId,
    required this.plans,
  });

  @override
  State<StatefulWidget> createState() => _MembershipCard();
}

class _MembershipCard extends State<MembershipCard>{

  bool isChecked = false;
  double? savedAmount = 0.0;
  double? discountedAmount = 0.0;
  //String? code = null;

  @override
  void initState() {
    super.initState();

    /*if(widget.coupon?.code!=null && (widget.coupon?.code?.lastIndexOf("E"))!=null) {
      code = widget.coupon?.code?.toString().substring(
          (widget.coupon?.code?.lastIndexOf("E"))! + 1 ?? 0,
          widget.coupon?.code?.length
      );
    } else {
      code = "0";
    }*/
    //discountedAmount = (4/100)*(int.parse(code.toString())??0);
    //savedAmount = (widget.packagesData?.amount??0) - (discountedAmount??0);
    discountedAmount = widget.plans?.couponSaving;
    savedAmount = (widget.plans?.amount??0) - (widget.plans?.couponSaving??0);

  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
              visible: false,
              child: Padding(
                  padding: EdgeInsets.only(right: 20),
                  child: Align(
                      alignment: Alignment.topRight,
                      child: Stack(
                        children: [
                          Container(
                            decoration:  BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(5),
                                topRight: Radius.circular(5),
                                bottomLeft: Radius.circular(0),
                                bottomRight: Radius.circular(0),
                              ),
                              color: widget.plans?.popularTag==true?AppColors.main:AppColors.transparent,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(3),
                              child: Text(
                                  widget.plans?.popularTag==true?Constants.popular:"-",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: Fontsize.normal1_1,
                                      fontFamily: 'Ubuntu',
                                      fontWeight: FontWeight.w500)),
                            ),
                          )
                        ],
                      )
                  )
              ),
          ),
          Container(
            decoration: Common.getBoxDecoration(AppColors.white, 10.0, widget.borderColor),
            child: Container(
              child: Column(
                children: [
                  Container(
                    decoration: Common.getBoxDecoration(widget.upperViewColor, 10.0,  AppColors.greyLight),
                    child: Padding(
                      padding: EdgeInsets.only(left: 0, right: 10, top: 0, bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              /*Container(
                                child: Image.asset(
                                  'assets/images/ic_package_icon.png',
                                  fit: BoxFit.cover,
                                  width: 30,
                                  height: 40,
                                ),
                              ),
                              SizedBox(width: 5,),
                              Expanded(
                                child: Text("${widget.packagesData?.title} pack"??"-",
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                        fontSize: Fontsize.normal1,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.w500)),
                              ),*/
                              Expanded(
                                  child: Container(
                                    padding: EdgeInsets.all(10),
                                    child: Text(widget.plans?.displayTitle??"-",
                                        style: const TextStyle(
                                            fontSize: Fontsize.normal1,
                                            fontFamily: 'Ubuntu',
                                            fontWeight: FontWeight.normal)),
                                  )
                              ),
                              /*Text("₹${widget.packagesData?.originalPrice??"-"}",
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: AppColors.grey,
                                  fontSize: Fontsize.normal2,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),*/
                              SizedBox(width: 10),
                              Visibility(
                                visible:  true,
                                  child: Text( "₹${widget.plans?.originalPrice}",
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                          fontSize: Fontsize.normal1,
                                          fontFamily: 'Ubuntu',
                                          fontWeight: FontWeight.bold)),
                              ),
                              SizedBox(width: 2,),
                              Text( widget.couponAppliedOnPlanId == widget.plans?.id ? "₹${discountedAmount??"-"} " : "₹${widget.plans?.amount}",
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      color: AppColors.main,
                                      fontSize: Fontsize.normal1,
                                      fontFamily: 'Ubuntu',
                                      fontWeight: FontWeight.bold)),
                              const Visibility(
                                visible: false,
                                  child: Text("/ month",
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          color: AppColors.grey,
                                          fontSize: Fontsize.normal1,
                                          fontFamily: 'Ubuntu',
                                          fontWeight: FontWeight.normal))
                              )
                            ],
                          ),
                        ],
                      )
                    ),
                  ),
                  Container(height: 60,
                      child: Common.getPoints(
                          Fontsize.normal1_1,
                          widget.plans?.points
                      )
                  ),
                  Visibility(
                    visible: false,
                      child: Column(
                        children: [
                          Padding(
                              padding: EdgeInsets.only(top: 5, left: 10, right: 10),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text( widget.coupon == null ? Constants.noOfferAvailable : Constants.bestOffers,
                                        style: TextStyle(
                                            fontSize: Fontsize.normal1,
                                            fontFamily: 'Ubuntu',
                                            fontWeight: FontWeight.normal)),
                                    const SizedBox(height: 5,),
                                    Visibility(
                                        visible: widget.couponAppliedOnPlanId != widget.plans?.id && widget.coupon != null,
                                        child: RichText(
                                          text: TextSpan(
                                            text: 'SAVE ₹${savedAmount??0} ',
                                            style: TextStyle(
                                                color: AppColors.grey,
                                                fontSize: Fontsize.normal1_1,
                                                fontFamily: 'Ubuntu',
                                                fontWeight: FontWeight.bold),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text: 'by applying coupon',
                                                style: TextStyle(
                                                    color: AppColors.grey,
                                                    fontSize: Fontsize.normal1_1,
                                                    fontFamily: 'Ubuntu',
                                                    fontWeight: FontWeight.normal),
                                              ),
                                            ],
                                          ),
                                        )
                                    ),
                                    Visibility(
                                      visible: widget.couponAppliedOnPlanId == widget.plans?.id,
                                      child: Text("Yay!!! you have saved ₹${savedAmount??0}",
                                          style: TextStyle(
                                              color: AppColors.green,
                                              fontSize: Fontsize.normal1_1,
                                              fontFamily: 'Ubuntu',
                                              fontWeight: FontWeight.normal)),
                                    )
                                  ],
                                ),
                              )
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Row(
                              children: [
                                Visibility(
                                    visible: (widget.coupon != null)? true : false,
                                    child: Expanded(
                                      child: Text( widget.couponAppliedOnPlanId == widget.plans?.id ? "${(widget.coupon?.code??"-")} APPLIED" : widget.coupon?.code??"",
                                          textAlign: TextAlign.left,
                                          style: const TextStyle(
                                              color: AppColors.main,
                                              fontSize: Fontsize.normal1_1,
                                              fontFamily: 'Ubuntu',
                                              fontWeight: FontWeight.w400)),
                                    )
                                ),
                                Visibility(
                                    visible: (widget.coupon != null && widget.applyOrRemoveOption)? true : false,
                                    child: InkWell(
                                      child: Container(
                                        padding: EdgeInsets.all(5),
                                        decoration: Common.getBoxDecoration(AppColors.mainLight3, 5.0,  AppColors.mainLight3),
                                        child: Text(widget.couponAppliedOnPlanId == widget.plans?.id? "REMOVE COUPON" : "APPLY COUPON",
                                            style: const TextStyle(
                                                fontSize: Fontsize.normal2,
                                                color: AppColors.main,
                                                fontFamily: 'Ubuntu',
                                                fontWeight: FontWeight.w500)),
                                      ),onTap: (){
                                      if(widget.couponAppliedOnPlanId == widget.plans?.id){
                                        var request = PackageCouponApplyRequest(
                                            promoCode: widget.coupon?.code,
                                            membershipPlanId: widget.plans?.id,
                                            coupon: widget.coupon
                                        );
                                        widget.onRemoved!(request);
                                      } else {
                                        var request = PackageCouponApplyRequest(
                                            promoCode: widget.coupon?.code,
                                            membershipPlanId: widget.plans?.id,
                                            coupon: widget.coupon
                                        );
                                        WidgetsBinding.instance.addPostFrameCallback((_) =>
                                            openBottomSheet(context,
                                                CouponAppliedPopup(
                                                  coupon: widget.coupon,
                                                  onClicked: (){},
                                                )
                                            )
                                        );
                                        WidgetsBinding.instance.addPostFrameCallback((_) =>
                                            widget.onApply!(request)
                                        );
                                      }
                                    },
                                    )
                                )
                              ],
                            ),
                          )
                        ],
                      )
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*tagBgColor(bool? poulartag){
    if(poulartag == true){
      return AppColors.main;
    } else {
      return AppColors.white;
    }
  }*/


  openBottomSheet(BuildContext context, CouponAppliedPopup couponAppliedPopup){
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return couponAppliedPopup;
      },
    );
  }


}