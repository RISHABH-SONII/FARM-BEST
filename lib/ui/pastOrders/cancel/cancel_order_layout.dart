
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../model/pastOrder/my_order_response.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../../../utils/generic_button_white.dart';


class CancelOrderLayout extends StatefulWidget{
  final OrderData? orderData;
  final ValueChanged<OrderData?> cancelOrder;
  const CancelOrderLayout({
    super.key, this.orderData, required this.cancelOrder,
  });

  @override
  State<StatefulWidget> createState() => _CancelOrderLayout();
}

class _CancelOrderLayout extends State<CancelOrderLayout>{

  @override
  Widget build(BuildContext context) {

    return Wrap(
        children: [
          Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    const SizedBox(height: 20,),
                    const Text( Constants.cancelOrder,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: Fontsize.heading1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 20,),
                    Text( "${Constants.areYouSureYou} ${widget.orderData?.id} ?",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          decoration: TextDecoration.none,
                          color: AppColors.grey,
                          fontSize: Fontsize.normal,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 20,),
                    const Text( Constants.anyPaidAmount,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          decoration: TextDecoration.none,
                          color: AppColors.grey,
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 20,),
                    Row(
                      children: [
                        Expanded(
                            child: Center(
                              child: GenericButtonWhite(
                                text: Constants.no,
                                onPressed: (){
                                  Navigator.pop(context);
                                },
                                width: (MediaQuery.of(context).size.width * 0.28),
                              ),
                            ),
                        ),
                        Expanded(
                            child: Center(
                              child: GenericButtonWhite(
                                text: Constants.yes,
                                onPressed: (){
                                  widget.cancelOrder(widget.orderData);
                                  Navigator.pop(context);
                                },
                                width: (MediaQuery.of(context).size.width * 0.28),
                              ),
                            )
                        ),
                      ],
                    ),
                    const SizedBox(height: 55,),
                  ],
                ),
              )
          ),
        ]
    );
  }

}
