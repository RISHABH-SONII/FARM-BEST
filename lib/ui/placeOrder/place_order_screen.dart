
import 'package:bakulfresh/model/placeOrders/place_order_request.dart';
import 'package:bakulfresh/model/supplyChain/price_detail_response.dart';
import 'package:bakulfresh/ui/payment/PaymentPage.dart';
import 'package:bakulfresh/ui/paymentStatus/payment_status_screen.dart';
import 'package:bakulfresh/ui/placeOrder/place_order_cubit.dart';
import 'package:bakulfresh/ui/placeOrder/place_order_state.dart';
import 'package:bakulfresh/ui/wallet/pay_option_layout.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/generic_button_go_to_cart.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di/di_module.dart';
import '../../model/packages/packages_response.dart';
import '../../utils/font_size.dart';
import '../../utils/routes.dart';
import '../home/home_screen.dart';

class PlaceOrderScreen extends StatefulWidget {

  final Plans? packagesData;
  const PlaceOrderScreen({super.key, required this.packagesData});

  @override
  State<StatefulWidget> createState() => _PlaceOrderScreen();
}

class _PlaceOrderScreen extends State<PlaceOrderScreen> {

  int selectedValue = 1;
  final bloc = getIt<PlaceOrderCubit>();

  bool couponApplied = true;
  bool payingViaWallet = true;
  Container? genericButtonContainer;
  String? leftString = null;
  Container? leftContainer = null;
  bool buyingVeggies = false;
  bool useWallet = true;
  PriceDetailResponse? priceDetailResponse = null;


  @override
  void initState() {
    super.initState();
    apiCalls();
    setTextForGenericButton(null, null, null);
  }

  apiCalls(){
    if(widget.packagesData == null){  //buying vegitables
      buyingVeggies = true;
      bloc.getPriceDetails(null, false, useWallet);
    } else {                           //buying membership
      buyingVeggies = false;
      var packageId = widget.packagesData!.id!;
      bloc.getPriceDetails(packageId, true, useWallet);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: BlocProvider<PlaceOrderCubit>.value(
            value: getIt<PlaceOrderCubit>(),
            child: Scaffold(
                appBar: Common.getCommonAppBar(),
                body: BlocBuilder<PlaceOrderCubit, PlaceOrderState>(
                    builder: (context, state) {
                      if(state is InitialPriceDetails) {
                        apiCalls();
                      } else if(state is SuccessPriceDetails){
                        var data = state.priceDetailResponse.data;
                        priceDetailResponse = state.priceDetailResponse;
                        setTextForGenericButton(
                            data?.totalItems,
                            data?.totalMarketPrice,
                            data?.totalPrice);

                        return Container(
                          color: AppColors.white,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 20),
                                Row(children: [
                                  IconButton(
                                    icon: Icon(Icons.arrow_back),
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                  getTitle()
                                ]),
                                const SizedBox(height: 15,),
                                Container(
                                  padding: EdgeInsets.all(20),
                                  color: AppColors.greyLight,
                                  child:  Column(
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
                                          Text(" ₹${state.priceDetailResponse.data?.totalPrice??"-"}",
                                              textAlign: TextAlign.start,
                                              style: const TextStyle(
                                                  color: AppColors.main,
                                                  fontSize: Fontsize.normal,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight: FontWeight.w600)),
                                        ],
                                      ),
                                      SizedBox(height: 10,),
                                      Row(
                                        children: [
                                          const Text(Constants.availableWalletBalance,
                                              textAlign: TextAlign.start,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight: FontWeight.w100)),
                                          Text(" ₹${state.priceDetailResponse.data?.user?.wallet?.balance??"-"}",
                                              textAlign: TextAlign.start,
                                              style: const TextStyle(
                                                  fontSize: Fontsize.normal1_1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight: FontWeight.w600)),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                Expanded(
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      color: AppColors.greyLight,
                                      child: SingleChildScrollView(
                                        child: Column(
                                            children: [
                                              //getPayOptionLayout(state),
                                              const SizedBox(height: 0,),
                                              Container(
                                                width: double.infinity,
                                                decoration: Common.getBoxDecoration(AppColors.white, 5.0, AppColors.white),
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
                                                  decoration: Common.getBoxDecoration(AppColors.white, 5.0, AppColors.white),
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
                                                        Text("Will be delivered by ${state.priceDetailResponse.data?.deliveryDate.toString()??"-"}",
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
                                                decoration: Common.getBoxDecoration(AppColors.white, 5.0, AppColors.white),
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
                                                      Text(getDeliveryAddress(state.priceDetailResponse.data?.user?.address),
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
                                Container(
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
                                )
                              ]
                          ),
                        );
                      }
                      else if(state is SuccessPlaceOrder) {
                        bloc.emitInitialState();

                        MixpanelController().order_placed(
                          state.placeOrderResponse.data?.orderId?.toString()??"",
                          priceDetailResponse?.data?.totalPrice.toString()??"",
                          priceDetailResponse?.data?.priceDetail?.walletPayment?.amount.toString()??"",
                        );

                        if(state.placeOrderResponse.data?.status == "paid"
                            && state.placeOrderResponse.data?.paymentUrl?.isEmpty == true){

                          var id = state.placeOrderResponse.data?.displayOrderId;
                          WidgetsBinding.instance.addPostFrameCallback((_) =>
                              openBottomSheet(
                                  PaymentStatusScreen(
                                    deliveryDate: state.placeOrderResponse.data?.deliveryDate,
                                      status: Constants.orderPlacedSuccessfull,
                                      orderId: id??"",
                                      okGotIt: (value){
                                        WidgetsBinding.instance.addPostFrameCallback((_) =>
                                            Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));
                                      }
                                  )
                              )
                          );

                        } else {

                          WidgetsBinding.instance.addPostFrameCallback((_) =>
                              Navigator.of(context).pushNamed(
                                  Routes.paymentPage,
                                  arguments: PaymentParams(
                                      url: state.placeOrderResponse.data?.paymentUrl??"",
                                      orderId: state.placeOrderResponse.data?.orderId??"",
                                      paymentId: state.placeOrderResponse.data?.paymentId??"",
                                      displayOrderId: state.placeOrderResponse.data?.displayOrderId??"",
                                      buyingMembership: false,
                                      buyingVeg: true,
                                      walletDeposit: false,
                                      deliveryDate: state.placeOrderResponse.data?.deliveryDate??"",
                                      razorpayOrderId: state.placeOrderResponse.data?.razorpayOrderId??"",
                                  )
                              )
                          );

                        }

                      } else if(state is SuccessPlaceOrderBuyMembership){
                        bloc.emitInitialState();

                        MixpanelController().order_placed(
                          state.buyMembershipResponse.data?.orderId?.toString()??"",
                          priceDetailResponse?.data?.totalPrice.toString()??"",
                          priceDetailResponse?.data?.priceDetail?.walletPayment?.amount.toString()??"",
                        );

                        if(state.buyMembershipResponse.data?.status == "paid"
                            && state.buyMembershipResponse.data?.paymentUrl?.isEmpty == true){

                          var id = state.buyMembershipResponse.data?.displayOrderId;
                          WidgetsBinding.instance.addPostFrameCallback((_) =>
                              openBottomSheet(
                                  PaymentStatusScreen(
                                      status: Constants.membershipPurchasedSuccefull,
                                      orderId: id??"",
                                      okGotIt: (value){
                                        WidgetsBinding.instance.addPostFrameCallback((_) =>
                                            Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));
                                      }
                                  )
                              )
                          );

                        } else {
                          WidgetsBinding.instance.addPostFrameCallback((_) =>
                              Navigator.of(context).pushNamed(
                                  Routes.paymentPage,
                                  arguments: PaymentParams(
                                      url: state.buyMembershipResponse.data?.paymentUrl??"",
                                      orderId: state.buyMembershipResponse.data?.orderId??"",
                                      paymentId: state.buyMembershipResponse.data?.paymentId??"",
                                      displayOrderId: state.buyMembershipResponse.data?.displayOrderId??"",
                                      buyingMembership: true,
                                      buyingVeg: false,
                                      walletDeposit: false,
                                      deliveryDate: state.buyMembershipResponse.data?.deliveryDate??"",
                                      razorpayOrderId: state.buyMembershipResponse.data?.razorpayOrderId??"",
                                  )
                              )
                          );
                        }
                      }
                      return Container();
                    }
                )
            )
        ),
      ),
    );
  }

  getBillDetails(SuccessPriceDetails state) {
    var items = state.priceDetailResponse.data?.items;
    var data = state.priceDetailResponse.data;
    couponApplied = data?.priceDetail?.discount?.coupon != null ? true : false ;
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

  /*checks(){
    couponApplied = true;
    payingViaWallet = true;
  }*/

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
        const SizedBox(height: 10,),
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

  setTextForGenericButton(int? totalItems, double? totalMarketPrice, double? totalPrice){
    if(buyingVeggies) {
      leftString = null;
      genericButtonContainer = Common.textForButton(
        totalItems.toString(),
        totalMarketPrice.toString(),
        totalPrice.toString(),
        false
      );
    } else {
      leftString = "₹${totalPrice.toString()}";
      genericButtonContainer = null;
    }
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

  getPaymentOptions() {
    return const Text("Pay Via Wallet (Balance - ₹50)",
        textAlign: TextAlign.left,
        style: TextStyle(
            fontSize: Fontsize.normal1,
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.normal)
    );
  }

  handleRadioValueChanged(int value) {
    setState(() {
      selectedValue = value;
    });
  }

  getPoints() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: Axis.horizontal,
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          width: MediaQuery
              .of(context)
              .size
              .width / 3,
          //child: Center(
          child: Row(
            children: [
              Image.asset('assets/images/ic_member_tick.png',
                  width: 30, height: 30),
              Flexible(
                  child: Text(
                    index == 0
                        ? Constants.getDailyFresh
                        : index == 1
                        ? Constants.noDeliveryFees
                        : Constants.noMinimumOrder,
                    style: const TextStyle(
                      color: AppColors.grey,
                      fontFamily: 'Ubuntu',
                      fontSize: Fontsize.normal1,
                    ),
                  ))
            ],
          ),
        );
        //);
      },
    );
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

  processPlaceOrderMembership(Plans? packagesData){
    if(packagesData?.id != null) {
      bloc.buyMembership(packagesData!.title!, packagesData.id!, packagesData.amount.toString(), useWallet);
    } else {
      Common.showToast("Member package id not found. Please try again later");
    }
  }

  placeOrderForVegitables(SuccessPriceDetails state) {
    bloc.placeOrder(useWallet);
  }

  String getDeliveryAddress(AddressPriceDetail? address) {
    return "${address?.flatNumber}, ${address?.block}, ${address?.building?.name}";
  }

  getPayOptionLayout(SuccessPriceDetails state) {
    var data = state.priceDetailResponse.data;
    var totalAmount = data?.totalPrice;
    var walletBanlance = data?.user?.wallet?.balance;
    var defaultOption = PaymentRadioOption.payViaUpiCreditCartEtc;
    if(useWallet){
      defaultOption = PaymentRadioOption.payViaWallet;
    }
    return PayOptionLayout(
      usingForVegitablePurchase: true,
      totalAmount: totalAmount?.toInt()??0,
      walletBalance: walletBanlance?.toInt()??0,
      onPaymentRadioChage: (radio){
        if(radio == PaymentRadioOption.payViaUpiCreditCartEtc){
          useWallet = false;
        } else {
          useWallet = true;
        }
        apiCalls();
      },
      defaultRadio: defaultOption,
    );
  }

  openBottomSheet(PaymentStatusScreen layout){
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
    ).whenComplete((){
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));
    });
  }

}


/*
class PlaceOrderArguments{
  final PackagesData packagesData;
  PlaceOrderArguments(this.packagesData);
}
*/

