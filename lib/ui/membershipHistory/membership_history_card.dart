import 'package:bakulfresh/model/membershipHistory/membership_history_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/pastOrder/my_order_response.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';

class MembershipHistoryCard extends StatefulWidget{
  final MembershipHistory membershipHistory;
  final ValueChanged<OrderData?> cancelOrder;
  const MembershipHistoryCard({super.key, required this.membershipHistory, required this.cancelOrder});

  @override
  State<StatefulWidget> createState() => _MembershipHistoryCard();
}

class _MembershipHistoryCard extends State<MembershipHistoryCard>{

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Container(
        decoration: Common.getBoxDecoration(AppColors.white, 10.0, AppColors.greyLight2),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children:  [
                  Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:  [
                          const Text(Constants.startDate,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  color: AppColors.grey,
                                  fontSize: Fontsize.normal2,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                          Text(Common.getTimeFromTimestamp(widget.membershipHistory.activeAt??null),
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.w500))
                        ],
                      ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:  [
                      const Text(Constants.endDate,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                              color: AppColors.grey,
                              fontSize: Fontsize.normal2,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.normal)),
                      Text(Common.getTimeFromTimestamp(widget.membershipHistory.expiresAt??null),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500))
                    ],
                  )
                ],
              ),
              divider(),
              SizedBox(height: 5,),
              Row(
                children: [
                  Expanded(
                      child: Text(widget.membershipHistory.package.description??"",
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500))
                  ),
                  Text("₹ ${widget.membershipHistory.package.amount}",
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500))
                ],
              ),
              Visibility(
                visible: widget.membershipHistory.couponCode == null ? false : true,
                  child: Row(
                    children: [
                      Expanded(
                          child: Text(widget.membershipHistory.couponCode??"",
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.w500))
                      ),
                      Text("₹ ${widget.membershipHistory.couponSaving}",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500))
                    ],
                  ),
              ),
              SizedBox(height: 5,),
              divider(),
              Row(
                children:  [
                  const Expanded(
                      child: Text(Constants.total,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                              color: AppColors.grey,
                              fontSize: Fontsize.normal2,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.normal))
                  ),
                  Text("₹ ${widget.membershipHistory.totalPrice??"-"}",
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500))
                ],
              ),
              divider(),
              Row(
                children:  [
                  Container(
                    decoration: Common.getBoxDecoration(
                        AppColors.greenLight4,
                        10.0,
                        AppColors.greenLight4
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Text("Saved ${widget.membershipHistory.saved??""}",
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: AppColors.white,
                              fontSize: Fontsize.normal1_1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                  Expanded(
                      child: Text("${widget.membershipHistory.totalOrders} ORDERS",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: AppColors.main,
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.normal)),
                  ),
                  Row(
                    children: [
                      Container(
                        decoration: Common.getBoxDecoration(
                            widget.membershipHistory.status == "active" ? AppColors.greenLight2: AppColors.FED7D7,
                            10.0,
                          widget.membershipHistory.status == "active" ? AppColors.greenLight2: AppColors.FED7D7,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Text(widget.membershipHistory.status.toUpperCase(),
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  color: widget.membershipHistory.status == "active"  ? AppColors.greenLight4: AppColors.FF5935,
                                  fontSize: Fontsize.normal1_1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 5,)
            ],
          ),
        )
      ),
    );
  }

  /*getList(MembershipHistory membershipHistory) {
    var items = membershipHistory;
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: items?.length,
      itemBuilder: (context, index) {
        //var weight = items?[index].price?.weight;
        //var unit = items?[index].price?.unit;
        var quantity = items?[index].count??0;
        var total = items?[index].price?.totalPrice??0;
        var name = items?[index].name;
        var weightAndUnit = '${Common().getWeight(items?[index])}';
        var title = "$name ($weightAndUnit * $quantity)";
        return GestureDetector(
          onTap: () {},
          child: Column(
            children: [
              SizedBox(height: 5,),
              Row(
                children: [
                  Expanded(
                      child: Text(title,
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500))
                  ),
                  Text("₹ $total",
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500))
                ],
              ),
              SizedBox(height: 5,),
            ],
          ),
        );
      },
    );
  }*/

  divider(){
    return Column(
      children: [
        SizedBox(height: 8,),
        Container(
          width: double.infinity,
          height: 1,
          color: AppColors.greyLight3,
        ),
        SizedBox(height: 8,),
      ],
    );
  }


}