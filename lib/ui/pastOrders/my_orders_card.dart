import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/pastOrder/my_order_response.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../feedback/feedback_screen.dart';
import 'cancel/cancel_order_layout.dart';
import 'need_help_screen.dart';

class PastOrdersCard extends StatefulWidget {
  final OrderData? orderData;
  final ValueChanged<OrderData?> cancelOrder;
  const PastOrdersCard(
      {super.key, required this.orderData, required this.cancelOrder});

  @override
  State<StatefulWidget> createState() => _PastOrdersCard();
}

class _PastOrdersCard extends State<PastOrdersCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Container(
          decoration: Common.getBoxDecoration(
              AppColors.white, 10.0, AppColors.greyLight2),
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(Constants.orderDate,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  color: AppColors.grey,
                                  fontSize: Fontsize.normal2,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                          Text(widget.orderData?.orderDate ?? "",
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
                      children: [
                        const Text(Constants.orderID,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                color: AppColors.grey,
                                fontSize: Fontsize.normal2,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.normal)),
                        Text(widget.orderData?.id ?? "",
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                                fontSize: Fontsize.normal1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w500))
                      ],
                    )
                    /*Expanded(
                      child: Text(widget.orderData?.orderDate??"",
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500))
                  ),*/
                  ],
                ),
                divider(),
                getList(widget.orderData),
                divider(),
                Row(
                  children: [
                    const Expanded(
                        child: Text(Constants.total,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                color: AppColors.grey,
                                fontSize: Fontsize.normal2,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.normal))),
                    Text("₹ ${widget.orderData?.totalPrice ?? ""}",
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                            fontSize: Fontsize.normal1,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.w500))
                  ],
                ),
                divider(),
                Row(
                  children: [
                    Expanded(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(Constants.deliveryDate,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                color: AppColors.grey,
                                fontSize: Fontsize.normal2,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.normal)),
                        Text(widget.orderData?.deliveryDate ?? "",
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                                fontSize: Fontsize.normal1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w500))
                      ],
                    )),
                    Expanded(child: decideCancelOrNeedHelp()),
                    Row(
                      children: [
                        Container(
                          decoration: Common.getBoxDecoration(
                              (widget.orderData?.status == "paid" ||
                                      widget.orderData?.status == "delivered")
                                  ? AppColors.greenLight2
                                  : AppColors.FED7D7,
                              10.0,
                              (widget.orderData?.status == "paid" ||
                                      widget.orderData?.status == "delivered")
                                  ? AppColors.greenLight2
                                  : AppColors.FED7D7),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(widget.orderData?.status ?? "",
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                    color:
                                        (widget.orderData?.status == "paid" ||
                                                widget.orderData?.status ==
                                                    "delivered")
                                            ? AppColors.green
                                            : AppColors.FF5935,
                                    fontSize: Fontsize.normal1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.normal)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                )
              ],
            ),
          )),
    );
  }

  getList(OrderData? orderData) {
    var items = orderData?.items;
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: items?.length,
      itemBuilder: (context, index) {
        //var weight = items?[index].price?.weight;
        //var unit = items?[index].price?.unit;
        var quantity = items?[index].count ?? 0;
        var total = items?[index].price?.totalPrice ?? 0;
        var name = items?[index].name;
        var weightAndUnit = '${Common().getWeight(items?[index])}';
        var title = "$name ($weightAndUnit * $quantity)";
        return GestureDetector(
          onTap: () {},
          child: Column(
            children: [
              SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  Expanded(
                      child: Text(title,
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500))),
                  Text("₹ $total",
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500))
                ],
              ),
              SizedBox(
                height: 5,
              ),
            ],
          ),
        );
      },
    );
  }

  divider() {
    return Column(
      children: [
        SizedBox(
          height: 8,
        ),
        Container(
          width: double.infinity,
          height: 1,
          color: AppColors.greyLight3,
        ),
        SizedBox(
          height: 8,
        ),
      ],
    );
  }

  openBottomSheet(BuildContext context, layout) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return layout;
      },
    );
  }

  decideCancelOrNeedHelp() {
    if (widget.orderData?.canCancel == true) {
      return InkWell(
          onTap: () {
            openBottomSheet(
                context,
                CancelOrderLayout(
                    orderData: widget.orderData,
                    cancelOrder: (OrderData? value) {
                      widget.cancelOrder(value);
                    }));
          },
          child: const Text(Constants.cancel,
              textAlign: TextAlign.left,
              style: TextStyle(
                  color: AppColors.main,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.w500)));
    } else {
      return InkWell(
          onTap: () {

            if (widget.orderData?.needHelp == true) {
              //openBottomSheet(context, NeedHelpScreen(orderId: widget.orderData?.id ?? "",));
              WidgetsBinding.instance.addPostFrameCallback((_) {
                String? orders = widget.orderData?.id;
                //List<String> sad = ["Quality Issue","Weight Issue","Got Different Item","Got Delivery Late"];
                List<SadReason> sad = [
                  SadReason.QualityIssue,
                  SadReason.WeightIssue,
                  SadReason.DifferentItem,
                  SadReason.DeliveryLate,
                  SadReason.ItemMissing,
                ];
                openFeedbackBottomSheet(FeedbackScreen(
                  orderFeedback: OrderFeedback(
                    displayOrderId: orders,
                    happy: null,
                    sad: sad,
                    orderId: orders,
                  ),
                  status: FeedbackScreen.showReason,
                  orderData: widget.orderData,
                ));
              });

            } else {
              Common.showToast(
                  "You can get help for the order within 24 hours after delivery");
            }
          },
          child: Text(Constants.needHelp,
              textAlign: TextAlign.left,
              style: TextStyle(
                  color: widget.orderData?.needHelp == true
                      ? AppColors.main
                      : AppColors.mainLight1,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.w500)));
    }
  }

  openFeedbackBottomSheet(FeedbackScreen layout) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return layout;
      },
    );
  }
}

enum SadReason {
  QualityIssue,
  WeightIssue,
  DifferentItem,
  ItemMissing,
  NotDelivered,
  DeliveryLate,
  GeneralQueries,
}
