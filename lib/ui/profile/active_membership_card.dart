import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/model/packages/new_package_response.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';

class ActiveMembershipCard extends StatefulWidget {
  final Membership? membership;
  const ActiveMembershipCard({required this.membership});

  @override
  State<StatefulWidget> createState() => _ActiveMembershipCard();
}

class _ActiveMembershipCard extends State<ActiveMembershipCard> {

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(10),
        child: Container(
            decoration: Common.getBoxDecoration(
                AppColors.white, 10.0, AppColors.greyLight2),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Row(
                    children:  [
                      const Expanded(
                          child: Text(Constants.activeMembership,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontSize: Fontsize.normal,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal))
                      ),
                      Container(
                        decoration: Common.getBoxDecoration(AppColors.green, 20.0, AppColors.green),
                        child:  Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Text("Saved  ₹${widget.membership?.membershipPlan?.saved??""}",
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: AppColors.mainLight2,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.membership?.membershipPlan?.displayTitle??"",
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                                fontSize: Fontsize.normal,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.bold)),
                        Container(height: 70, child: Common.getPoints(
                            Fontsize.normal2,
                          widget.membership?.membershipPlan?.points
                        )),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10,),
                Text("Membership will be active till ${Common.getTimeFromTimestamp(widget.membership?.expiresAt?.toInt()??null)}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: Fontsize.normal2,
                        color: Colors.red,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.normal)),
                const SizedBox(height: 10,),
              ],
            )
        )
    );
  }


}