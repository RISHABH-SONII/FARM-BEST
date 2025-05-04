

import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bakulfresh/model/supplyChain/price_detail_response.dart';

import '../../model/home/home_response.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../placeOrder/place_order_state.dart';


class BillingLayout extends StatefulWidget{

  final PriceDetailResponse? priceDetailResponse;
  BillingLayout({required this.priceDetailResponse});

  @override
  State<StatefulWidget> createState() => _BillingLayout();

}

class _BillingLayout extends State<BillingLayout>{

  var buyingVeggies = true;

  @override
  Widget build(BuildContext context) {
    if(widget.priceDetailResponse!=null) {
      var state = SuccessPriceDetails(widget.priceDetailResponse!);
      return Container(
        color: AppColors.white,
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5,),
              Container(
                padding: EdgeInsets.all(10),
                color: AppColors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text(Constants.payableAmount,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                                color: AppColors.main,
                                fontSize: Fontsize.normal,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.normal)),
                        Text(" ₹${state.priceDetailResponse.data?.totalPrice ??
                            "-"}",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: AppColors.main,
                                fontSize: Fontsize.normal,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        const Text(Constants.availableWalletBalance,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                                fontSize: Fontsize.normal1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w100)),
                        Text(" ₹${state.priceDetailResponse.data?.user?.wallet
                            ?.balance ?? "-"}",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                fontSize: Fontsize.normal1_1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Visibility(
                      visible: state.priceDetailResponse.data?.user?.coin?.balance!=null,
                        child: Row(
                          children: [
                            const Text(Constants.availableBakulCoins,
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    color: AppColors.main,
                                    fontSize: Fontsize.normal1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.w100)),
                            Text(" ${state.priceDetailResponse.data?.user?.coin?.balance??0}",
                                textAlign: TextAlign.start,
                                style: const TextStyle(
                                    fontSize: Fontsize.normal1_1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.w600)),
                          ],
                        )
                    )
                  ],
                ),
              ),
              Flexible(
                  child: Container(
                    padding: EdgeInsets.all(0),
                    color: AppColors.greyLight,
                    child: SingleChildScrollView(
                      child: Column(
                          children: [
                            //getPayOptionLayout(state),
                            const SizedBox(height: 0,),
                            Container(
                              width: double.infinity,
                              decoration: Common.getBoxDecoration(
                                  AppColors.white, 5.0, AppColors.white),
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 20,),
                                    const Text(Constants.billdetails,
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                            fontSize: Fontsize.heading1,
                                            fontFamily: 'Ubuntu',
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 20,),
                                    getBillDetails(state),
                                    const SizedBox(height: 10,)
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Visibility(
                              visible: buyingVeggies,
                              child: Container(
                                width: double.infinity,
                                decoration: Common.getBoxDecoration(AppColors
                                    .white, 5.0, AppColors.white),
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 20,),
                                      const Text(Constants.deliverydate,
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                              fontSize: Fontsize.heading1,
                                              fontFamily: 'Ubuntu',
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 20,),
                                      Text("Will be delivered by ${state
                                          .priceDetailResponse.data
                                          ?.deliveryDate.toString() ?? "-"}",
                                          textAlign: TextAlign.start,
                                          style: const TextStyle(
                                              fontSize: Fontsize.normal1,
                                              fontFamily: 'Ubuntu',
                                              color: AppColors.grey,
                                              fontWeight: FontWeight.normal)),
                                      const SizedBox(height: 10,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20,),
                            Container(
                              width: double.infinity,
                              decoration: Common.getBoxDecoration(
                                  AppColors.white, 5.0, AppColors.white),
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 20,),
                                    const Text(Constants.deliveryLocation,
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                            fontSize: Fontsize.heading1,
                                            fontFamily: 'Ubuntu',
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 20,),
                                    Text(getDeliveryAddress(
                                        state.priceDetailResponse.data?.user
                                            ?.address),
                                        textAlign: TextAlign.start,
                                        style: const TextStyle(
                                            fontSize: Fontsize.normal1,
                                            fontFamily: 'Ubuntu',
                                            color: AppColors.grey,
                                            fontWeight: FontWeight.normal)),
                                    const SizedBox(height: 10,)
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20,),
                          ]
                      ),
                    ),
                  )
              ),
              /*Container(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: Column(
                children: [
                  const SizedBox(height: 10,),
                  GenericButtonGoToCart(
                    leftString: leftString,
                    leftContainer: genericButtonContainer,
                    right: Constants.placeOrder,
                    onPressed: () {
                      MixpanelController().place_order_clicked();
                      if(buyingVeggies) {
                        placeOrderForVegitables(state);
                      } else {
                        processPlaceOrderMembership(widget.packagesData);
                      }
                    },
                    width: double.infinity,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            )*/
            ]
        ),
      );
    } else {
      return Container();
    }
  }


  getTitle() {
    String title = Constants.placeOrder;
    if(!buyingVeggies){
      title = Constants.buyMembership;
    }
    return Text(title,
        textAlign: TextAlign.left,
        style: const TextStyle(
            fontSize: Fontsize.heading1,
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.bold));
  }


  getBillDetails(SuccessPriceDetails state) {
    var items = state.priceDetailResponse.data?.items;
    var data = state.priceDetailResponse.data;
    var couponApplied = data?.priceDetail?.discount?.coupon != null ? true : false ;
    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items?.length,
          itemBuilder: (context, index) {
            //var weight = items?[index].price?.weight;
            //var unit = items?[index].price?.unit;
            var quantity = items?[index].count??0;
            var total = items?[index].price?.totalPrice??0;
            var name = items?[index].name;
            var weightAndUnit = '${Common().getWeight(items?[index])}';
            var title = "$name ($weightAndUnit * $quantity)";
            return Column(
              children: [
                template(
                    title??"",
                    total.toString(),
                    AppColors.grey, false, false
                ),
              ],
            );
          },
        ),
        Visibility(
          visible: data?.membershipPlan?.description != null,
          child: template(data?.membershipPlan?.description??"-",
              data?.membershipPlan?.amount.toString()??"-",
              AppColors.grey, false, false),
        ),
        Visibility(
          visible: couponApplied && buyingVeggies,
          child: template("${data?.priceDetail?.discount?.coupon} Coupon applied",
              data?.priceDetail?.discount?.price.toString()??"-",
              AppColors.main, false, true),
        ),
        // Visibility(
        //   visible: data?.priceDetail?.coinPayment?.amount != null,
        //   child: template("Bakul coins (10% of cart value)",
        //       data?.priceDetail?.coinPayment?.amount.toString()??"-",
        //       AppColors.main, false, true),
        // ),
        Visibility(
          visible: data?.priceDetail?.deliveryCharges?.price != null,
          child: template(Constants.deliveryCharges,
              data?.priceDetail?.deliveryCharges?.price.toString()??"-",
              AppColors.main, false, false),
        ),
        Visibility(
          visible: data?.priceDetail?.packagingFee?.price != null,
          child: template(Constants.packagingFee,
              data?.priceDetail?.packagingFee?.price.toString()??"-",
              AppColors.main, false, false),
        ),
        Visibility(
          visible: data?.priceDetail?.walletPayment?.amount != null,
          child: template(Constants.payingViaWallet,
              data?.priceDetail?.walletPayment?.amount.toString()??"-",
              AppColors.main, false, true),
        ),
        finalTemplate(data?.totalPrice.toString()??"-")
      ],
    );
  }


  template(String name, String amount, Color appColors, bool strike, bool putMinus ){
    var line = TextDecoration.none;
    var minus = "";
    if(strike){
      line = TextDecoration.lineThrough;
    }
    if(putMinus){
      minus = "-";
    }
    return Column(
      children: [
        Row(
          children: [
            Expanded(
                child: Text(name,
                    textAlign: TextAlign.start,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: Fontsize.normal1,
                        fontFamily: 'Ubuntu',
                        color: appColors,
                        fontWeight: FontWeight.normal))),
            Text("$minus ₹$amount",
                textAlign: TextAlign.start,
                style: TextStyle(
                    decoration: line,
                    fontSize: Fontsize.normal1,
                    fontFamily: 'Ubuntu',
                    color: appColors,
                    fontWeight: FontWeight.normal))
          ],
        ),
        const SizedBox(height: 10,),
      ],
    );
  }

  finalTemplate(String finalAmount){
    return Column(
      children: [
        Container(height: 1, color: AppColors.greyLight3,),
        const SizedBox(height: 10,),
        Row(
          children: [
            const Expanded(
                child: Text(Constants.total,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        fontSize: Fontsize.normal1,
                        fontFamily: 'Ubuntu',
                        color: AppColors.grey,
                        fontWeight: FontWeight.normal))),
            Text("₹$finalAmount",
                textAlign: TextAlign.start,
                style: const TextStyle(
                    fontSize: Fontsize.normal,
                    fontFamily: 'Ubuntu',
                    color: Colors.black,
                    fontWeight: FontWeight.normal))
          ],
        ),
        const SizedBox(height: 10,),
      ],
    );
  }

  String getDeliveryAddress(AddressPriceDetail? address) {
    log("ADDRESS DATA ${address!.toJson()}");
    return "${address?.flatNumber}, ${address?.block}, ${address?.building?.name}";
  }

}