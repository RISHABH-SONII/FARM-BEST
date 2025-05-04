import 'package:bakulfresh/ui/wallet/wallet_cubit.dart';
import 'package:bakulfresh/ui/wallet/wallet_state.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di/di_module.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/routes.dart';
import '../payment/PaymentPage.dart';
import 'addmoney_layout.dart';

class WalletScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _WalletScreen();
}

class _WalletScreen extends State<WalletScreen> {
  final bloc = getIt<WalletCubit>();
  final TextEditingController _textControllerAmount = TextEditingController();

  @override
  void initState() {
    super.initState();
    bloc.getWallet();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WalletCubit>.value(
        value: getIt<WalletCubit>(),
        child: Scaffold(
          appBar: Common.getCommonAppBar(),
          body: BlocBuilder<WalletCubit, WalletState>(builder: (context, state) {
            if (state is InitialStatex){
              bloc.getWallet();
            } else if (state is SuccessWalletDeposit){
              bloc.emitInitial();
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.of(context).pushNamed(
                    Routes.paymentPage,
                    arguments: PaymentParams(
                        url: state.placeOrderResponse.data?.paymentUrl ?? "",
                        orderId: state.placeOrderResponse.data?.orderId ?? "",
                        paymentId: state.placeOrderResponse.data?.paymentId ?? "",
                        displayOrderId: state.placeOrderResponse.data?.displayOrderId ?? "",
                        buyingMembership: false,
                        buyingVeg: false,
                        walletDeposit: true,
                        deliveryDate: state.placeOrderResponse.data?.deliveryDate ?? "",
                        razorpayOrderId: state.placeOrderResponse.data?.razorpayOrderId ?? "",
                    )
                );
              });
            } else if(state is ErrorWalletDeposit){
              bloc.getWallet();
            } else if (state is SuccessWallet) {
              return Column(
                children: [
                  SizedBox(height: 0),
                  Row(children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back),
                      color: Colors.black,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const Text(Constants.wallet,
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            fontSize: Fontsize.heading1,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.bold)),
                  ]),
                  SizedBox(height: 10),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                          padding: EdgeInsets.all(10),
                          color: AppColors.greyLight,
                          child: Column(
                              children: [
                                /*SizedBox(height: 0),
                          Row(children: [
                            IconButton(
                              icon: Icon(Icons.arrow_back),
                              color: Colors.black,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            const Text(Constants.wallet,
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                    fontSize: Fontsize.heading1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.bold)),
                          ]),
                          SizedBox(height: 10),*/
                                Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: Common.getBoxDecoration(AppColors.white, 30.0, AppColors.white),
                                  child: Column(
                                    children: [
                                      Visibility(
                                          visible: true,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                  "₹ ${state.walletResponse.data?.wallet?.balance}",
                                                  textAlign: TextAlign.left,
                                                  style: const TextStyle(
                                                      color: AppColors.main,
                                                      fontSize: Fontsize.heading3,
                                                      fontFamily: 'Ubuntu',
                                                      fontWeight: FontWeight.bold)),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              const Text(Constants.yourWalletBalance,
                                                  textAlign: TextAlign.left,
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: Fontsize.normal,
                                                      fontFamily: 'Ubuntu',
                                                      fontWeight: FontWeight.normal)),
                                              const SizedBox(
                                                height: 30,
                                              ),
                                              addMoney(state),
                                              const SizedBox(
                                                height: 20,
                                              ),
                                            ],
                                          )
                                      ),
                                      process(state)
                                    ],
                                  ),
                                )
                              ]
                          )
                      ),
                    ),
                  )
                ],
              );
              //return ;
            }
            return emptyScreen();
          }),
        ));
  }

  process(SuccessWallet state) {
    if (state.walletResponse.data != null &&
        state.walletResponse.data?.transactions?.isNotEmpty == true) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getTransactionHistoryList(state)
            ],
          )
          /*Expanded(
            child:*/ /*SingleChildScrollView(
                child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(0),
                  child: Container(
                    *//*decoration: Common.getBoxDecoration(
                        AppColors.white, 30.0, AppColors.white),*//*
                    child: Padding(
                      padding: EdgeInsets.all(0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          getTransactionHistoryList(state)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )),*/
          /*)*/
        ],
      );
    } else {
      return emptyScreen();
    }
  }

  getTransactionHistoryList(SuccessWallet state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(Constants.transactionHistory,
            textAlign: TextAlign.left,
            style: TextStyle(
                color: AppColors.main,
                fontSize: Fontsize.normal,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.w500)),
        const SizedBox(
          height: 20,
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: state.walletResponse.data?.transactions?.length,
          itemBuilder: (context, index) {
            var item = state.walletResponse.data?.transactions?[index];
            return GestureDetector(
                onTap: () {
                  /*setState(() {
              selectedIndex = index;
            });*/
                },
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Text.rich(
                              TextSpan(
                                text:
                                    "${item?.notes ?? "-"} (${item?.type ?? "-"}) ",
                                style: const TextStyle(
                                    fontSize: Fontsize.normal1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.w500),
                                children: <TextSpan>[
                                  TextSpan(
                                      text: "${item?.status ?? "-"}",
                                      style: const TextStyle(
                                          color: AppColors.main,
                                          fontSize: Fontsize.normal2,
                                          fontFamily: 'Ubuntu',
                                          fontWeight: FontWeight.w500))
                                ],
                              ),
                            ),
                            /*Text("${item?.notes??"-"} (${item?.type??"-"})  ${item?.status??"-"}  ",
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.w500)),*/
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                                "${item?.date ?? "-"} (Ref No.${item?.id ?? "-"})",
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                    color: AppColors.grey,
                                    fontSize: Fontsize.normal1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.normal)),
                          ],
                        )),
                        Text(
                            "${getTypeOperator(item?.type)}₹ ${item?.amount ?? "-"}",
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                                fontSize: Fontsize.normal1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      height: 1,
                      color: AppColors.greyLight3,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                  ],
                ));
          },
        )
      ],
    );
  }

  getTypeOperator(String? type) {
    switch (type) {
      case "credit":
        {
          return "+";
        }
      case "debit":
        {
          return "-";
        }
    }
    return "";
  }

  addMoney(SuccessWallet state) {
    return Container(
      decoration: Common.getBoxDecoration(
          AppColors.greyLight4, 10.0, AppColors.greyLight4),
      child: Common.getDottedBox(
        AppColors.main,
        10.0,
        AppColors.main,
        Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(Constants.addMoneytoYour,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontSize: Fontsize.normal1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.w500)),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Expanded(
                      child: Container(
                    decoration: Common.getBoxDecoration(
                        AppColors.white, 10.0, AppColors.white),
                    child:  Padding(
                      padding: EdgeInsets.only(left: 10, right: 10),
                      child: TextField(
                        controller: _textControllerAmount,
                          enabled: false,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                          textAlign: TextAlign.left,
                          cursorColor: Colors.black,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w500)),
                    ),
                  )),
                  const SizedBox(
                    width: 10,
                  ),
                  Container(
                      //decoration: Common.getBoxDecoration(AppColors.main, 20.0, AppColors.main),
                      child: Padding(
                          padding: EdgeInsets.all(10),
                          child: GenericButton(
                            text: Constants.add,
                            onPressed: () {
                              /*openBottomSheetWallet(context, AddMoneyLayout(
                                  amount: _textControllerAmount.text.toString()
                              ));*/
                              if(!_textControllerAmount.text.isEmpty) {
                                bloc.walletDeposit(
                                    _textControllerAmount.text.toString());
                              } else {
                                Common.showToast("Please add amount to continue");
                              }
                            },
                            width: null,
                            enable: true,
                          ))),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 30,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.walletResponse.data?.wallet?.topups?.length,
                  itemBuilder: (context, index) {
                    var item = state.walletResponse.data?.wallet?.topups?[index];
                    return GestureDetector(
                        onTap: () {
                          _textControllerAmount.text = item.toString();
                        },
                        child: Container(
                            child: getAmount("₹ $item"),
                        )
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  getAmount(String amount) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5),
      child: Container(
          decoration: Common.getBoxDecoration(AppColors.greyLight4, 20.0, AppColors.main),
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5),
            child: Text(amount,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: AppColors.main,
                    fontSize: Fontsize.normal1,
                    fontFamily: 'Ubuntu',
                    fontWeight: FontWeight.w500)),
          )),
    );
  }

  openBottomSheetWallet(BuildContext context, layout) {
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

  emptyScreen() {
    return Container(
        color: AppColors.white,
        child:  Column(crossAxisAlignment: CrossAxisAlignment.start, children: const[
          SizedBox(height: 20),
          /*Row(children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              color: Colors.black,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const Text(Constants.wallet,
                textAlign: TextAlign.left,
                style: TextStyle(
                    fontSize: Fontsize.heading1,
                    fontFamily: 'Ubuntu',
                    fontWeight: FontWeight.bold)),
          ]),*/
          /*const Expanded(
            child:*/ Center(
              child: Text("No transactions found",
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: Colors.black,
                      fontFamily: 'Ubuntu',))
            ),
          //)
        ]));
  }
}
