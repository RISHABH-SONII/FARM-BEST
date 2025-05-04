
import 'dart:core';
import 'dart:io';

import 'package:bakulfresh/utils/common.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../di/di_module.dart';
import '../../model/home/home_response.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../home/home_screen.dart';
import '../paymentStatus/payment_status_screen.dart';
import '../placeOrder/place_order_cubit.dart';
import '../placeOrder/place_order_state.dart';

class PaymentPage extends StatefulWidget{
  final String url;
  final String orderid;
  final String paymentId;
  final String displayOrderId;
  final bool buyingMembership;
  final bool buyingVeg;
  final bool walletDeposit;
  final String deliveryDate;
  final String razorpayOrderId;
  const PaymentPage({super.key,
    required this.url,
    required this.orderid,
    required this.paymentId,
    required this.displayOrderId,
    required this.buyingMembership,
    required this.buyingVeg,
    required this.walletDeposit,
    required this.deliveryDate,
    required this.razorpayOrderId,
  });

  @override
  State<StatefulWidget> createState() => _PaymentPage();

}

class _PaymentPage extends State<PaymentPage>{

  WebViewController? _controller = null;
  final bloc = getIt<PlaceOrderCubit>();
  bool gotStatus = false;
  bool success = false;
  bool buttonClicked = false;
  late Razorpay _razorpay;
  User? user;


  @override
  void initState() {
    super.initState();

    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    if(widget.razorpayOrderId.isNotEmpty) {
      getIt<SharedPref>().saveOrderId(widget.razorpayOrderId);
      _openCheckout();
    } else {
      Common.showToast("Order Id not found");
      goBackTwice();
    }
  }

  @override
  Widget build(BuildContext context) {

    return BlocProvider<PlaceOrderCubit>.value(
      value: getIt<PlaceOrderCubit>(),
      child: Scaffold(
        body: BlocBuilder<PlaceOrderCubit, PlaceOrderState>(
            builder: (context, state) {
              if(state is InitialPaymentPage){

              } else if(state is SuccessPaymentStatus){
                gotStatus = true;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  getIt<SharedPref>().removeOrderId();
                });
                switch(state.paymentStatusResponse.data?.status){
                  case Constants.PAYMENT_ERROR:
                    WidgetsBinding.instance.addPostFrameCallback((_) =>
                        openBottomSheet(
                            PaymentStatusScreen(
                                status: Constants.paymentFailed,
                                orderId: widget.displayOrderId??"",
                                okGotIt: (value){
                                  buttonClicked = true;
                                  if(widget.walletDeposit){
                                    goBackTwice();
                                  } else {
                                    goBackThrice();
                                  }
                                }
                            ), (value){
                          if(widget.walletDeposit){
                            goBackOnce();
                          } else {
                            goBackThrice();
                          }
                        }
                        )
                    );
                    break;
                  case Constants.PAYMENT_FAILED:
                    WidgetsBinding.instance.addPostFrameCallback((_) =>
                        openBottomSheet(
                            PaymentStatusScreen(
                                status: Constants.paymentFailed,
                                orderId: widget.displayOrderId??"",
                                okGotIt: (value){
                                  buttonClicked = true;
                                  if(widget.walletDeposit){
                                    goBackTwice();
                                  } else {
                                    goBackThrice();
                                  }
                                }
                            ), (value){
                          if(widget.walletDeposit){
                            goBackOnce();
                          } else {
                            goBackThrice();
                          }
                        }
                        )
                    );
                    break;
                  case Constants.PAYMENT_PENDING:
                    WidgetsBinding.instance.addPostFrameCallback((_) =>
                        openBottomSheet(
                            PaymentStatusScreen(
                                status: Constants.paymentProcessing,
                                orderId: widget.displayOrderId??"",
                                okGotIt: (value){
                                  buttonClicked = true;
                                  if(widget.walletDeposit){
                                    goBackTwice();
                                  } else {
                                    goBackThrice();
                                  }
                                }
                            ), (value){
                          if(widget.walletDeposit){
                            goBackOnce();
                          } else {
                            goBackThrice();
                          }
                        }
                        )
                    );
                    break;
                  case Constants.PAYMENT_SUCCESS:
                    WidgetsBinding.instance.addPostFrameCallback((_) =>
                        openBottomSheet(
                            PaymentStatusScreen(
                                deliveryDate: widget.deliveryDate??"",
                                status: decideMessage(),
                                orderId: widget.displayOrderId??"",
                                okGotIt: (value){
                                  buttonClicked = true;
                                  if (widget.buyingVeg || widget.buyingMembership) {
                                    goToHome();
                                  } else {
                                    goBackOnce();
                                  }
                                }
                            ), (value){
                          if (widget.buyingVeg || widget.buyingMembership) {
                            goToHome();
                          } else {
                            goBackOnce();
                          }
                        }
                        )
                    );
                    break;
                }
                /*if(success) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    openBottomSheet(
                        PaymentStatusScreen(
                            status: decideMessage(),
                            orderId: widget.displayOrderId,
                            okGotIt: (value) {
                              buttonClicked = true;
                              if (widget.buyingVeg || widget.buyingMembership) {
                                goToHome();
                              } else {
                                goBackOnce();
                              }
                            }
                        ), (value) {
                      if (widget.buyingVeg || widget.buyingMembership) {
                        goToHome();
                      } else {
                        goBackOnce();
                      }
                    });
                  });
                } else {
                  WidgetsBinding.instance.addPostFrameCallback((_) =>
                      openBottomSheet(
                          PaymentStatusScreen(
                              status: Constants.paymentFailed,
                              orderId: widget.displayOrderId,
                              okGotIt: (value){
                                buttonClicked = true;
                                if(widget.walletDeposit){
                                  goBackTwice();
                                } else {
                                  goBackThrice();
                                }
                              }
                          ), (value){
                        if(widget.walletDeposit){
                          goBackOnce();
                        } else {
                          goBackThrice();
                        }
                      }
                      ));
                }*/
                bloc.emitInitialPaymentPage();
              } else if(state is ErrorPaymentStatus){
                gotStatus = true;
                WidgetsBinding.instance.addPostFrameCallback((_) =>
                    Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));
              }
              return Container(
                child: Text(""),
              );
              /*return WillPopScope(
                  child: Container(
                    color: Colors.white,
                    child: SafeArea(
                        child: Scaffold(
                          body: Column(
                            children: [
                              Expanded(
                                  child: SingleChildScrollView(
                                    child: Container(
                                        height: MediaQuery.of(context).size.height,
                                        width: MediaQuery.of(context).size.width,
                                        child: WebView(
                                          onWebViewCreated: (controller) {
                                            _controller = controller;
                                            //_controller?.evaluateJavascript('window.abc()');
                                          },
                                          javascriptMode: JavascriptMode.unrestricted,
                                          javascriptChannels: <JavascriptChannel>{
                                            JavascriptChannel(
                                                name: 'MessageInvoker',
                                                onMessageReceived: (s) {
                                                  JavascriptMessage jm = s;
                                                  print("jojkjk: " + jm.message);
                                                  switch(jm.message){
                                                    case "success":{
                                                      gotStatus = true;
                                                      openBottomSheet(
                                                          PaymentStatusScreen(
                                                            status: decideMessage(),
                                                            orderId: widget.displayOrderId,
                                                              okGotIt: (value){
                                                                buttonClicked = true;
                                                                goToHome();
                                                              }
                                                          ), (value){
                                                            goToHome();
                                                          }
                                                      );
                                                      break;
                                                    }
                                                    case "fail":{
                                                      gotStatus = true;
                                                      openBottomSheet(
                                                          PaymentStatusScreen(
                                                              status: Constants.paymentFailed,
                                                              orderId: widget.displayOrderId,
                                                              okGotIt: (value){
                                                                buttonClicked = true;
                                                                if(widget.walletDeposit){
                                                                  goBackTwice();
                                                                } else {
                                                                  goBackTwice();
                                                                }
                                                              }
                                                          ), (value){
                                                            if(widget.walletDeposit){
                                                              goBackOnce();
                                                            } else {
                                                              goBackTwice();
                                                            }
                                                          }
                                                      );
                                                      break;
                                                    }
                                                    case "pending":{
                                                      gotStatus = true;
                                                      openBottomSheet(
                                                        PaymentStatusScreen(
                                                            status: Constants.paymentFailed,
                                                            orderId: widget.displayOrderId,
                                                            okGotIt: (value){
                                                              buttonClicked = true;
                                                              if(widget.walletDeposit){
                                                                goBackTwice();
                                                              } else {
                                                                goBackTwice();
                                                              }
                                                            }
                                                        ), (value){
                                                          if(widget.walletDeposit){
                                                            goBackOnce();
                                                          } else {
                                                            goBackTwice();
                                                          }
                                                        }
                                                      );
                                                      break;
                                                    }
                                                    default: {
                                                      gotStatus = true;
                                                      openBottomSheet(
                                                        PaymentStatusScreen(
                                                            status: Constants.paymentFailed,
                                                            orderId: widget.displayOrderId,
                                                            okGotIt: (value){
                                                              buttonClicked = true;
                                                              if(widget.walletDeposit){
                                                                goBackTwice();
                                                              } else {
                                                                goBackTwice();
                                                              }
                                                            }
                                                        ), (value){
                                                          if(widget.walletDeposit){
                                                            goBackOnce();
                                                          } else {
                                                            goBackTwice();
                                                          }
                                                        }
                                                      );
                                                      break;
                                                    }
                                                  }
                                                }),
                                          },
                                          initialUrl: widget.url,
                                          gestureRecognizers: Set()
                                            ..add(Factory<VerticalDragGestureRecognizer>(() => VerticalDragGestureRecognizer())),
                                        )
                                    ),
                                  )
                              )
                            ],
                          ),
                        )
                    ),
                  ),
                  onWillPop: () async {
                    //Navigator.of(context).pop(true);
                    //Navigator.pop(context);
                    //bloc.paymentStatus(widget.paymentId);
                    Common.showToast("Do not close this or go back");
                    return false;
                  }
              );*/
            }
        )
      )
    );
  }

  decideMessage(){
    if(widget.buyingMembership) {
      return Constants.membershipPurchasedSuccefull;
    } else if(widget.buyingVeg){
      return Constants.orderPlacedSuccessfull;
    } else if(widget.walletDeposit){
      return Constants.paymentSuccessfull;
    }
  }

  _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }}

  goBackOnce(){
    Navigator.pop(context);
  }

  goBackTwice(){
    Navigator.pop(context);
    Navigator.pop(context);
  }

  goBackThrice(){
    Navigator.pop(context);
    Navigator.pop(context);
    Navigator.pop(context);
  }

  goToHome(){
    WidgetsBinding.instance.addPostFrameCallback((_) =>
        Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));
  }


  openBottomSheet(PaymentStatusScreen layout, ValueChanged<bool> actionWhenComplete){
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
      if(!buttonClicked) {
        actionWhenComplete(true);
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _razorpay.clear();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    print("Payment success");
    gotStatus = true;
    success = true;
    if (response.paymentId != null) {
      bloc.paymentStatus(response.paymentId!, widget.razorpayOrderId);
    } else {
      Common.showToast("Payment id not found");
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment error: ${response.message}");
    gotStatus = true;
    success = false;
    //bloc.paymentStatus(widget.razorpayOrderId, "failed");
    bloc.paymentStatus(null, widget.razorpayOrderId);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External wallet: ${response.walletName}");
  }

  void _openCheckout() async {
    var user = await getUser();
    var phone = user?.mobileNumber??"";
    var options = {
      'key': 'rzp_live_kvZE73sDzdu5Up',
      'name': 'Farmsbest',
      'order_id': widget.razorpayOrderId,
      'description': 'Farmsbest Payment',
      'prefill': {'contact': phone, 'email': ''},
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  Future<User?> getUser() async {
    User? user = await getIt<SharedPref>().getUser();
    return user;
  }
}


class PaymentParams {
  final String url;
  final String orderId;
  final String paymentId;
  final String displayOrderId;
  final bool buyingMembership;
  final bool buyingVeg;
  final bool walletDeposit;
  final String deliveryDate;
  final String razorpayOrderId;

  PaymentParams({required this.url, required this.orderId, required this.paymentId, required this.displayOrderId, required this.buyingMembership, required this.walletDeposit, required this.buyingVeg, required this.deliveryDate, required this.razorpayOrderId});
}