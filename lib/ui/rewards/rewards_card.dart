import 'package:bakulfresh/model/membershipHistory/membership_history_response.dart';
import 'package:bakulfresh/model/wallet/wallet_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/home/rewards_response.dart';
import '../../model/pastOrder/my_order_response.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';

class RewardsCard extends StatefulWidget{
  final Transaction? transactions;
  const RewardsCard(this.transactions);

  @override
  State<StatefulWidget> createState() => _RewardsCard();
}

class _RewardsCard extends State<RewardsCard>{

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Container(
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
                          Text("${widget.transactions?.type} for order  ",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  color: AppColors.grey,
                                  fontSize: Fontsize.normal2,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                          Text("${widget.transactions?.date}",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.w500))
                        ],
                      ),
                  ),
                  Text(widget.transactions?.type=="debit"?"-₹ ${widget.transactions?.amount}":"+₹ ${widget.transactions?.amount}",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: widget.transactions?.type=="debit"?Colors.red:AppColors.green,
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500))
                ],
              ),
              divider(),
            ],
          ),
        )
      ),
    );
  }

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