
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../model/packages/package_coupon_apply_request.dart';
import '../../../model/supplyChain/cart_list_response.dart';
import '../../../model/supplyChain/promotion_request.dart';
import '../../../utils/common.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../couponApplied/coupon_applied_popup.dart';


class CouponsLayout extends StatefulWidget{
  final ValueChanged<PackageCouponApplyRequest> onRemove;
  final ValueChanged<PackageCouponApplyRequest> onApply;
  final String? membershipPlanId;
  final List<Coupon>? coupons;
  bool applied;
  Coupon? appliedCoupon;


  CouponsLayout({
    super.key,
    required this.membershipPlanId,
    required this.coupons,
    required this.onRemove,
    required this.onApply,
    required this.applied,
    required this.appliedCoupon,
  });

  @override
  State<StatefulWidget> createState() => _CouponsLayout();
}

class _CouponsLayout extends State<CouponsLayout>{

  int _currentPage = 0;
  PageController _controller = PageController(initialPage: 0, keepPage: false);
  Color? couponColor;

  @override
  void initState() {
    super.initState();

    if(widget.coupons != null && widget.appliedCoupon != null) {
      for (int i = 0; i < widget.coupons!.length; i++) {
        if(widget.coupons?[i].id == widget.appliedCoupon?.id){
          _currentPage = i;
          _controller = PageController(initialPage: _currentPage, keepPage: false);
        }
      }
    }

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.transparent,
      child: Container(
          child: Column(
            children: [
              Container(
                height: 60,
                child: getViewPager(widget.coupons),
              ),
              Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: pageIndicator(),
                ),
              ),
            ],
          )
      ),
    );
  }

  getViewPager(List<Coupon>? coupon){
    var items = coupon;
    if(items != null) {
      return PageView.builder(
          controller: _controller,
          itemCount: items.length,
          onPageChanged: (index) {
            setState(() {
              _currentPage = index;
            });
          },
          itemBuilder: (context, index) {
            var applyallowed = items[index].active == true;

            return Padding(
              padding: const EdgeInsets.all(0),
              child: Container(
                decoration: Common.getBoxDecoration(
                    AppColors.white, 15.0, AppColors.mainLight1),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 5, right: 5, top: 2, bottom: 2),
                  child: Row(
                    children: [
                      Container(
                        decoration: Common.getBoxDecoration(
                            AppColors.mainLight2, 10.0, AppColors.main),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Text(items[index].code ?? "",
                            style: Common.textStyle(
                                Fontsize.normal, AppColors.main,
                                FontWeight.w500),),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Expanded(
                          child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text((widget.appliedCoupon?.code == items[index].code)?"Applied !!":items[index].text??"",
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: Common.textStyle(
                                      Fontsize.normal1_1,
                                      couponColor,
                                      FontWeight.normal
                                  )))),
                      const SizedBox(height: 30),
                      InkWell(
                        child: Text((widget.appliedCoupon?.code == items[index].code)?"REMOVE":"APPLY",
                            style: Common.textStyle(
                                Fontsize.normal1,
                                applyallowed?AppColors.main:AppColors.grey.withOpacity(0.5),
                                FontWeight.bold)),
                        onTap: () {
                          setState(() {
                            if(widget.applied && widget.appliedCoupon?.code == items[index].code){
                              var request = PackageCouponApplyRequest(
                                promoCode: items[index].code,
                                membershipPlanId: widget.membershipPlanId,
                                coupon: items[index]
                              );
                              items[index].applied = false;
                              widget.appliedCoupon = null;
                              widget.onRemove(request);
                            } else {
                              if(applyallowed) {
                                var request = PackageCouponApplyRequest(
                                  promoCode: items[index].code,
                                  membershipPlanId: widget.membershipPlanId,
                                  coupon: items[index]
                                );
                                widget.appliedCoupon = items[index];
                                WidgetsBinding.instance.addPostFrameCallback((_) =>
                                    openBottomSheet(context,
                                        CouponAppliedPopup(
                                          coupon: widget.appliedCoupon,
                                          onClicked: (){

                                          },
                                        )
                                    )
                                );
                                WidgetsBinding.instance.addPostFrameCallback((_) =>
                                    widget.onApply(request)
                                );
                              }
                            }
                          });
                        }
                      )
                    ],
                  ),
                ),
              ),
            );
          }
      );
    } else {
      return null;
    }
  }


  textCoupon(){
    if(widget.applied){
      couponColor = AppColors.white;
    } else {
      couponColor = AppColors.greyLight7;
    }
  }


  List<Widget> pageIndicator() {
    List<Widget> indicators = [];
    var length = widget.coupons?.length??0;
    for (int i = 0; i < length; i++) {
      indicators.add(Container(
        width: 8.0,
        height: 8.0,
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == i ? AppColors.main : Colors.grey),
      ));
    }
    return indicators;
  }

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
