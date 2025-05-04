import 'dart:async';
import 'dart:collection';

import 'package:bakulfresh/model/packages/package_coupon_apply_request.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/model/supplyChain/cart_list_response.dart';
import 'package:bakulfresh/ui/membership/coupons/coupons_layout.dart';
import 'package:bakulfresh/ui/membership/membership_cubit.dart';
import 'package:bakulfresh/ui/membership/offerForYou/offer_for_you_popup.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../di/di_module.dart';
import '../../model/home/home_response.dart';
import '../../model/packages/new_package_response.dart';
import '../../utils/font_size.dart';
import '../../utils/generic_button_go_to_cart.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../address/address_screen.dart';
import '../payment/PaymentPage.dart';
import '../paymentStatus/payment_status_screen.dart';
import 'membership_card.dart';

class MembershipScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _MembershipScreen();
}

class _MembershipScreen extends State<MembershipScreen> with TickerProviderStateMixin {

  final bloc = getIt<MembershipCubit>();
  var packageCount = 0;
  int? selectedIndex;
  User? user;
  Address? address;
  BothPackage? selectedPackage;
  bool manuallySelected = false;
  bool somethingChanged = false;
  bool useWallet = true;
  String? selectedTime = "monthly";
  var enableMonthly = true;
  SuccessMembership? successMembership;
  //String? appliedCoupon;
  String? leftString;
  var genericButtonContainer;
  bool _applied = false;
  Coupon? _appliedCoupon;
  String? _appliedMembershipPlanId;
  late final AnimationController _lottieController;
  var lottiePlayDuration = 3;
  var lottieVisible = false;

  @override
  void initState() {
    super.initState();

    _lottieController = AnimationController(duration: Duration(seconds: lottiePlayDuration), vsync: this);

    getAddress();
    bloc.getMembership();
  }

  Future<Address?> getAddress() async {
    user = await getUser();
    address = user?.address;
    return address;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Stack(
          children: [
            BlocProvider<MembershipCubit>.value(
                value: getIt<MembershipCubit>(),
                child: Scaffold(
                    appBar: Common.getCommonAppBar(),
                    body: BlocBuilder<MembershipCubit, MembershipState>(
                        builder: (context, state) {
                          if (state is InitialState) {
                            bloc.getMembership();
                          } else if (state is SuccessMembership) {
                            successMembership = state;
                          } else if (state is SuccessMembershipApplyCoupon) {
                            bloc.emitInitialState();
                            // WidgetsBinding.instance.addPostFrameCallback((_) =>
                            //     setTextForGenericButton(
                            //         0,
                            //         state.packageCouponApplyResponse.amount,
                            //         state.packageCouponApplyResponse.payingAmount
                            //     )
                            // );
                          } else if(state is SuccessBuyMembership){
                            /*bloc.emitInitialState();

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
                                          deliveryDate: state.buyMembershipResponse.data?.deliveryDate??""
                                      )
                                  )
                              );
                            }*/
                          }
                          if(successMembership != null){
                            return Container(
                              color: AppColors.white,
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 10),
                                    Row(children: [
                                      IconButton(
                                        icon: Icon(Icons.arrow_back),
                                        onPressed: () {
                                          Navigator.pop(context, somethingChanged == true);
                                        },
                                      ),
                                      const Text(Constants.selectAPlan,
                                          textAlign: TextAlign.left,
                                          style: TextStyle(
                                              fontSize: Fontsize.normal,
                                              fontFamily: 'Ubuntu',
                                              fontWeight: FontWeight.bold)),
                                    ]),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Container(
                                      height: 10,
                                      color: AppColors.greyLight,
                                    ),
                                    Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 3, vertical: 10),
                                          child: SingleChildScrollView(
                                            child: Column(children: [
                                              /*const Text(Constants.choosePlanThatSuits,
                                                  style: TextStyle(
                                                      color: AppColors.grey,
                                                      fontSize: Fontsize.normal1,
                                                      fontFamily: 'Ubuntu',
                                                      fontWeight: FontWeight.normal)),*/
                                              Container(height: 60,
                                                  child: Common.getPoints(Fontsize.normal1_1,
                                                      Points(
                                                          one: Constants.thirtyDaysFree,
                                                          two: Constants.orderByGet,
                                                          three: Constants.flatOff)
                                                  )),
                                              /*getMembershipLists(
                                                  successMembership?.packagesResponse.data?["$selectedTime"]?.plans,
                                                  selectedTime,
                                                  successMembership?.packagesResponse.data?["$selectedTime"]?.coupons,
                                              )*/
                                              InkWell(
                                                child: provideMembersCard(0,
                                                    null,
                                                    successMembership?.packagesResponse.data?.twoFiftygm,
                                                  successMembership?.packagesResponse.data?.twoFiftygm.monthly,
                                                ),
                                                onTap: (){
                                                  selectedPackage = successMembership?.packagesResponse.data?.twoFiftygm;
                                                  goAhead(selectedPackage);
                                                },
                                              ),
                                              InkWell(
                                                child: provideMembersCard(0,
                                                    null,
                                                    successMembership?.packagesResponse.data?.fiveHundredgm,
                                                  successMembership?.packagesResponse.data?.fiveHundredgm.monthly,
                                                ),
                                                onTap: (){
                                                  selectedPackage = successMembership?.packagesResponse.data?.fiveHundredgm;
                                                  goAhead(selectedPackage);
                                                },
                                              ),
                                              InkWell(
                                                child: provideMembersCard(0,
                                                    null,
                                                    successMembership?.packagesResponse.data?.onekg,
                                                  successMembership?.packagesResponse.data?.onekg.monthly,
                                                ),
                                                onTap: (){
                                                  selectedPackage = successMembership?.packagesResponse.data?.onekg;
                                                  goAhead(selectedPackage);
                                                },
                                              ),
                                            ]),
                                          ),
                                        )
                                    ),
                                    /*Visibility(
                                      visible: false,
                                        child: Padding(
                                            padding: EdgeInsets.only(left: 10, right: 10, bottom: 5),
                                            child: Column(
                                              children: [
                                                Visibility(
                                                  //visible: ((successMembership?.packagesResponse.data?["$selectedTime"]?.coupons?.length??0)>0)?true:false,
                                                    visible: false,
                                                    child: CouponsLayout(
                                                      applied: _applied,
                                                      appliedCoupon: _appliedCoupon,
                                                      coupons: successMembership?.packagesResponse.data?["$selectedTime"]?.coupons,
                                                      membershipPlanId: selectedPackage?.id,
                                                      onRemove: (packageCouponApplyRequest){
                                                        setState(() {
                                                          _applied = false;
                                                          _appliedCoupon = null;
                                                          setTextForGenericButton(
                                                            0,
                                                            selectedPackage?.originalPrice as double,
                                                            selectedPackage?.amount as double,
                                                          );
                                                        });
                                                      },
                                                      onApply: (packageCouponApplyRequest){
                                                        packageCouponApplyRequest.orderId = null;
                                                        _applied = true;
                                                        _appliedCoupon = packageCouponApplyRequest.coupon;
                                                        bloc.applyMembershipCoupon(packageCouponApplyRequest);
                                                        playLottie();
                                                      },
                                                    )
                                                ),
                                                const SizedBox(height: 0),
                                                GenericButtonGoToCart(
                                                  leftString: leftString,
                                                  leftContainer: genericButtonContainer,
                                                  right: Constants.next,
                                                  onPressed: () {
                                                    if(selectedIndex == null){
                                                      Common.showToast(Constants.pleaseSelectAPlan);
                                                    } else {
                                                      MixpanelController().buy_membership(selectedPackage?.title??"", selectedPackage?.amount.toString()??"");
                                                      decideNavigation();
                                                    }
                                                  },
                                                  width: double.infinity,
                                                ),
                                                const SizedBox(height: 50),
                                              ],
                                            )
                                        )
                                    )*/
                                  ]),
                            );
                          } else {
                            return  Container(
                              child: Text("No Data"),
                            );
                          }
                        }
                        )
                )
            ),
            Visibility(
                visible: lottieVisible,
                child: couponAppliedLottie()
            )
          ],
        ),
        onWillPop: () async {
          Navigator.pop(context, somethingChanged == true);
          return true;
        });
  }

  setTextForGenericButton(int? totalItems, double? totalMarketPrice, double? totalPrice){
    setState(() {
      genericButtonContainer = Common.textForButton(
          "-",
          totalMarketPrice.toString(),
          totalPrice.toString(),
          true
      );
    });
  }

  decideNavigation(Plans? selectedPlan) async {
    getAddress().then((_address){
      //if(_address?.flatNumber == null || _address?.flatNumber?.isEmpty == true){
        var address = AddressScreenArguments(
            packagesData: selectedPackage,
            coupon: null,
            couponAppliedOnPlanId: _appliedMembershipPlanId,
            selectedPlan: selectedPlan
        );
        WidgetsBinding.instance.addPostFrameCallback((_) =>
            Navigator.of(context).pushNamed(Routes.addressScreen, arguments: address)
                .then((value){
                  somethingChanged = true;
              //decideNavigation2();
            }
            )
        );
      //} else {
        /*WidgetsBinding.instance.addPostFrameCallback((_) =>
            Navigator.of(context).pushNamed(Routes.placeOrderScreen, arguments: selectedPackage));*/
        //processPlaceOrderMembership(selectedPackage);
      //}
    });

  }

  /*void decideNavigation2() async {
    getAddress().then((_address){
      if(_address?.flatNumber == null || _address?.flatNumber?.isEmpty == true){
        Common.showToast("You have to set address before buying membership");
      } else {
        *//*WidgetsBinding.instance.addPostFrameCallback((_) =>
            Navigator.of(context).pushNamed(Routes.placeOrderScreen, arguments: selectedPackage));*//*
        //processPlaceOrderMembership(selectedPackage);
      }
    });
  }*/

  /*processPlaceOrderMembership(Plans? packagesData){
    if(packagesData?.id != null) {
      var code = _appliedCoupon?.code;
      bloc.buyMembership(packagesData!.title!, packagesData.id!, packagesData.amount.toString(), useWallet, code);
    } else {
      Common.showToast("Member package id not found. Please try again later");
    }
  }*/

  /*getCoupon(List<Coupon>? coupons){
    var coupon = null;
    if((coupons?.length??0)>0){
      coupon = coupons?[0];
    }
    return coupon;
  }*/

  /*getMembershipLists(List<Plans>? plans, String? selectedTime, List<Coupon>? coupons) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: plans?.length,
      itemBuilder: (context, index) {
        if(!manuallySelected) {
          if (plans?[index].popularTag == true) {
            WidgetsBinding.instance.addPostFrameCallback((_) =>
                setState(() {
                  manuallySelected = true;
                  selectedIndex = index;
                  selectedPackage = plans?[index];
                  setTextForGenericButton(
                    0,
                    selectedPackage?.originalPrice as double,
                    selectedPackage?.amount as double,
                  );
                }));
          }
        }
        return GestureDetector(
          onTap: () {
            setState(() {
              _applied = false;
              _appliedCoupon = null;
              _appliedMembershipPlanId = null;
              manuallySelected = true;
              selectedIndex = index;
              selectedPackage = plans?[index];
              setTextForGenericButton(
                0,
                selectedPackage?.originalPrice as double,
                selectedPackage?.amount as double,
              );
              openBottomSheetOfferForYou(
                  OfferForYouPopup(
                      coupon: null,
                      plans: selectedPackage,
                      membershipCard: provideMembersCard(
                          index,
                          selectedIndex??0,
                          plans?[index],
                          getCoupon(coupons)
                      ),
                      onQuaterlyClicked: (){
                        decideNavigation();
                      },
                      onMonthlyClicked: (){

                      }
                  )
              );
            });
          },
          child: provideMembersCard(index,
              selectedIndex,
              plans?[index],
              getCoupon(coupons)
          ),
        );
      },
    );
  }*/

  goAhead(BothPackage? bothPackage){
    openBottomSheetOfferForYou(
        OfferForYouPopup(
            coupon: null,
            plans: bothPackage?.monthly,
            membershipCard: provideMembersCard(
                0,
                null,
                bothPackage,
                bothPackage?.quarterly,
                upperViewColor: AppColors.F1FFE3
            ),
            onQuaterlyClicked: (){
              decideNavigation(
                  bothPackage?.quarterly
              );
            },
            onMonthlyClicked: (){
              decideNavigation(
                  bothPackage?.monthly
              );
            }
        )
    );
  }

  provideMembersCard(
      int index,
      int? _selectedIndex,
      BothPackage? monthlydata,
      Plans? usePlan,
      {Color? upperViewColor = AppColors.mainLight2}
      ) {
    return MembershipCard(
        borderColor: (index == _selectedIndex) ? AppColors.main : AppColors.greyLight1,
        upperViewColor: upperViewColor ?? AppColors.mainLight2,
        bothPackage: monthlydata,
        plans: usePlan,
        applyOrRemoveOption: true,
        onRemoved: (packageCouponApplyRequest){
          onRemove(packageCouponApplyRequest);
        },
        coupon: null,
        onApply: (packageCouponApplyRequest){
          if(_selectedIndex != index){
            setState(() {
              manuallySelected = true;
              selectedIndex = index;
              //selectedPackage = monthlydata;
            });
          }
          onApply(packageCouponApplyRequest);
        },
        couponAppliedOnPlanId: _appliedMembershipPlanId,
    );
  }

  onRemove(PackageCouponApplyRequest? packageCouponApplyRequest){
    /*setState(() {
      _applied = false;
      _appliedCoupon = null;
      _appliedMembershipPlanId = null;
      setTextForGenericButton(
        0,
        selectedPackage?.originalPrice as double,
        selectedPackage?.amount as double,
      );
    });*/
  }

  onApply(packageCouponApplyRequest){
    /*packageCouponApplyRequest.orderId = null;
    _applied = true;
    _appliedCoupon = packageCouponApplyRequest.coupon;
    _appliedMembershipPlanId = packageCouponApplyRequest.membershipPlanId;
    bloc.applyMembershipCoupon(packageCouponApplyRequest);
    playLottie();*/
  }



  openBottomSheetOfferForYou(OfferForYouPopup layout){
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
      /*WidgetsBinding.instance.addPostFrameCallback((_) =>
          Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));*/
    });
  }

  static getUser() async {
    User? user = await getIt<SharedPref>().getUser();
    return user;
  }

  couponAppliedLottie(){
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Lottie.asset(
          'assets/lottie/coupon.json',
          fit: BoxFit.fitHeight,
          repeat: false,
          controller: _lottieController,
          onLoaded: (c){
            _lottieController
              ..duration = c.duration
              ..forward();
          }
      ),
    );
  }

  playLottie(){
    setState(() {
      _lottieController.reset();
      _lottieController.forward();
      lottieVisible = true;
      Timer( Duration(seconds: lottiePlayDuration), () {
        setState(() {
          lottieVisible = false;
        });
      });
    });
  }

}