import 'dart:async';
import 'dart:math';

import 'package:bakulfresh/model/categoriesAndProducts/categories_and_products_response.dart';
import 'package:bakulfresh/model/home/home_response.dart'as home;
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/model/supplyChain/cart_list_response.dart';
import 'package:bakulfresh/model/supplyChain/price_detail_response.dart';
import 'package:bakulfresh/model/supplyChain/promotion_request.dart';
import 'package:bakulfresh/ui/cart/removeMembership/remove_membership_layout.dart';
import 'package:bakulfresh/ui/category/category_screen.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../di/di_module.dart';
import '../../model/packages/package_coupon_apply_request.dart';
import '../../model/placeOrders/place_order_request.dart';
import '../../model/supplyChain/remove_membership_from_cart_request.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/generic_button_go_to_cart.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../category/category_card.dart';
import '../category/category_state.dart';
import '../membership/coupons/coupons_layout.dart';
import '../membership/membership_card.dart';
import '../membership/offerForYou/offer_for_you_popup.dart';
import '../payment/PaymentPage.dart';
import '../paymentStatus/payment_status_screen.dart';
import 'billing_layout.dart';
import 'cart_cubit.dart';
import 'cart_state.dart';

class CartScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _CartScreen();
}

class _CartScreen extends State<CartScreen> with TickerProviderStateMixin {
  bool isChecked = false;
  final bloc = getIt<CartCubit>();

  bool couponApplied = false;
  Color? couponColor;
  String? couponText;
  String? couponAction;
  SuccessCartListFCart? successCartListFCart;
  PriceDetailResponse? priceDetailResponse;
  bool somethingChanged = false;
  int totalItemCount = 0;
  Container? genericButtonContainer;
  home.Membership? membership;
  bool fromRecommended = false;
  PageController _controller = PageController(initialPage: 0, keepPage: false);
  late final AnimationController _lottieController;
  var lottieVisible = false;
  var lottiePlayDuration = 3;
  bool useWallet = true;
  String? _appliedMembershipPlanId;
  bool _applied = false;
  Coupon? _appliedCoupon;

  @override
  void initState() {
    super.initState();

    _lottieController = AnimationController(
        duration: Duration(seconds: lottiePlayDuration), vsync: this);

    apiCalls();
    getMembership();
    textCoupon();
  }

  apiCalls() {
    //buyingVeggies = true;
    bloc.getCartList();
  }

  getMembership() async {
    membership = await getIt<SharedPref>().getMembership();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Container(
          color: AppColors.white,
          child: SafeArea(
              child: BlocProvider<CartCubit>.value(
                  value: getIt<CartCubit>(),
                  child: Scaffold(
                    appBar: Common.getCommonAppBar(),
                    body: BlocBuilder<CartCubit, CartState>(
                      builder: (context, state) {
                        if (state is SuccessCartListFCart) {
                          bloc.emitInitialState();
                          successCartListFCart = state;
                          bloc.getPriceDetails(null, false, useWallet);
                          setTextForGenericButton(state.cartListResponse.data);
                          return mainContainer(successCartListFCart!);
                        } else if (state is SuccessAddFCart) {
                          bloc.emitInitialState();
                          if (fromRecommended) {
                            fromRecommended = false;
                          }
                          apiCalls();
                          setTextForGenericButton(state.addToCartResponse.data);
                          if (successCartListFCart != null) {
                            somethingChanged = true;
                            return mainContainer(successCartListFCart!);
                          }
                        } else if (state is SuccessRemoveFCart) {
                          bloc.emitInitialState();
                          setTextForGenericButton(
                              state.removeFromCartResponse.data);
                          apiCalls();
                          if (successCartListFCart != null) {
                            somethingChanged = true;
                            return mainContainer(successCartListFCart!);
                          }
                        } else if (state is SuccessRemoveMembershipFCart) {
                          bloc.emitInitialState();
                          setTextForGenericButton(
                              state.removeFromCartResponse.data);
                          apiCalls();
                          if (successCartListFCart != null) {
                            somethingChanged = true;
                            return mainContainer(successCartListFCart!);
                          }
                        } else if (state is SuccessApplyPromotion) {
                          _controller = PageController(
                              initialPage: _currentPage, keepPage: false);
                          print(
                              "APPLY PROMOTIONS ${state.packageCouponApplyResponse.message}");
                          if (state.packageCouponApplyResponse.message ==
                              "promocode applied successfully") {
                            playLottie();
                          }
                          apiCalls();
                        } else if (state is ErrorApplyPromotion) {
                          _controller = PageController(
                              initialPage: _currentPage, keepPage: false);
                          apiCalls();
                        } else if (state is SuccessPlaceOrder) {
                          bloc.emitInitialState();

                          if (state.placeOrderResponse.data?.status == "paid" &&
                              state.placeOrderResponse.data?.paymentUrl
                                      ?.isEmpty ==
                                  true) {
                            WidgetsBinding.instance.addPostFrameCallback((_) =>
                                openBottomSheet(PaymentStatusScreen(
                                  deliveryDate: state.placeOrderResponse.data
                                          ?.deliveryDate ??
                                      "",
                                  status: Constants.orderPlacedSuccessfull,
                                  orderId: state.placeOrderResponse.data
                                          ?.displayOrderId ??
                                      "",
                                  okGotIt: (value) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) =>
                                            Navigator.pushNamedAndRemoveUntil(
                                                context,
                                                Routes.mainScreen,
                                                (route) => false));
                                  },
                                )));
                          } else {
                            WidgetsBinding.instance.addPostFrameCallback((_) =>
                                Navigator.of(context)
                                    .pushNamed(Routes.paymentPage,
                                        arguments: PaymentParams(
                                          url: state.placeOrderResponse.data
                                                  ?.paymentUrl ??
                                              "",
                                          orderId: state.placeOrderResponse.data
                                                  ?.orderId ??
                                              "",
                                          paymentId: state.placeOrderResponse
                                                  .data?.paymentId ??
                                              "",
                                          displayOrderId: state
                                                  .placeOrderResponse
                                                  .data
                                                  ?.displayOrderId ??
                                              "",
                                          buyingMembership: false,
                                          buyingVeg: true,
                                          walletDeposit: false,
                                          deliveryDate: state.placeOrderResponse
                                                  .data?.deliveryDate ??
                                              "",
                                          razorpayOrderId: state
                                                  .placeOrderResponse
                                                  .data
                                                  ?.razorpayOrderId ??
                                              "",
                                        )));
                          }
                        } else if (state is SuccessPriceDetails) {
                          priceDetailResponse = state.priceDetailResponse;
                          setFinalPrice();
                          if (successCartListFCart != null) {
                            return mainContainer(successCartListFCart!);
                          }
                        }
                        return Container();
                      },
                    ),
                  ))),
        ),
        onWillPop: () async {
          Navigator.pop(context, somethingChanged);
          return true;
        });
  }

  mainContainer(state) {
    var coupons = successCartListFCart?.cartListResponse.data?.coupon;
    var membershipPlan =
        successCartListFCart?.cartListResponse.data?.membershipPlan;
    var appliedPromotion =
        successCartListFCart?.cartListResponse.data?.appliedPromotion;
    _applied =
        successCartListFCart?.cartListResponse.data?.appliedPromotion?.active ==
            true;
    _appliedCoupon =
        successCartListFCart?.cartListResponse.data?.appliedPromotion;

    var membershipAdded = membershipPlan != null;
    if (membershipAdded) {
      MixpanelController().membership_added_to_cart(
          membershipPlan?.amount.toString() ?? "",
          membershipPlan?.validity.toString() ?? "");
    }
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Row(children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  //Navigator.pop(context, somethingChanged);
                  Navigator.pop(context, true);
                },
              ),
              const Text("My cart",
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontSize: Fontsize.heading1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.bold)),
            ]),
            Expanded(
                child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          const SizedBox(height: 5),
                          Visibility(
                              visible: membershipAdded,
                              child: Column(
                                children: [
                                  membershipRenewal(membershipPlan),
                                  const SizedBox(height: 5),
                                  MembershipCard(
                                      borderColor: AppColors.greyLight1,
                                      upperViewColor: AppColors.mainLight2,
                                      applyOrRemoveOption: true,
                                      onRemoved: (packageId) {
                                        setState(() {
                                          if (_applied) {
                                            bloc.removePromotion(
                                                PromotionRequest(
                                              orderId: successCartListFCart
                                                  ?.cartListResponse
                                                  .data
                                                  ?.orderId,
                                              // membershipPlanId:
                                              //     successCartListFCart
                                              //         ?.cartListResponse
                                              //         ?.data
                                              //         ?.membershipPlan
                                              //         ?.id,
                                              promo_id: null,
                                            ));
                                          }
                                          _applied = false;
                                          _appliedCoupon = null;
                                          _appliedMembershipPlanId = null;
                                        });
                                      },
                                      coupon: coupons?.isNotEmpty == true
                                          ? coupons![0]
                                          : null,
                                      onApply: (PackageCouponApplyRequest
                                          packageCouponApplyRequest) {
                                        setState(() {
                                          _applied = true;
                                          _appliedCoupon =
                                              packageCouponApplyRequest.coupon;
                                          _appliedMembershipPlanId =
                                              packageCouponApplyRequest
                                                  .membershipPlanId;
                                          if (packageCouponApplyRequest
                                                  .coupon?.applyAllowed ==
                                              true) {
                                            MixpanelController().apply_coupon(
                                                packageCouponApplyRequest
                                                        .coupon?.code ??
                                                    "",
                                                successCartListFCart
                                                        ?.cartListResponse
                                                        .data
                                                        ?.totalItems
                                                        .toString() ??
                                                    "");
                                            bloc.applyPromotion(
                                                PromotionRequest(
                                              orderId: successCartListFCart
                                                  ?.cartListResponse
                                                  .data
                                                  ?.orderId,
                                              // membershipPlanId:
                                              //     successCartListFCart
                                              //         ?.cartListResponse
                                              //         ?.data
                                              //         ?.membershipPlan
                                              //         ?.id,
                                              promo_id:
                                                  packageCouponApplyRequest
                                                      .coupon?.code,
                                            ));
                                          }
                                          // playLottie();
                                        });
                                      },
                                      couponAppliedOnPlanId:
                                          _appliedMembershipPlanId,
                                      bothPackage: null,
                                      plans: successCartListFCart
                                          ?.cartListResponse
                                          .data
                                          ?.membershipPlan),
                                  InkWell(
                                    child: const Text(
                                        Constants.clickHereToRemove,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: AppColors.main,
                                            color: AppColors.main,
                                            fontSize: Fontsize.normal1_1,
                                            fontFamily: 'Ubuntu',
                                            fontWeight: FontWeight.w400)),
                                    onTap: () {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) =>
                                              openBottomSheetForRemovingMembership(
                                                  RemoveMembershipPopup(
                                                      message: membershipPlan
                                                              ?.renewableNotes ??
                                                          "",
                                                      yes: (bool) {
                                                        _appliedMembershipPlanId =
                                                            null;
                                                        MixpanelController()
                                                            .remove_membership_from_cart(
                                                                membershipPlan
                                                                        ?.amount
                                                                        .toString() ??
                                                                    "",
                                                                membershipPlan
                                                                        ?.validity
                                                                        .toString() ??
                                                                    "");
                                                        bloc.removeMembershipFromCart(
                                                            RemoveMembershipCartRequest(
                                                                membershipPlan:
                                                                    true));
                                                        removeMember();
                                                      })));
                                    },
                                  )
                                ],
                              )),
                          Container(
                            color: AppColors.greyLight,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: getItemsList(),
                            ),
                          ),
                          Visibility(
                              visible: true,
                              child: Container(
                                decoration: Common.getBoxDecoration(
                                    AppColors.white, 10.0, AppColors.greyLight),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 15, left: 5, bottom: 15),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(Constants.youMayAlsoLike,
                                          style: TextStyle(
                                              fontSize: Fontsize.normal1,
                                              fontFamily: 'Ubuntu',
                                              fontWeight: FontWeight.bold)),
                                      getRecommendedList(membership),
                                    ],
                                  ),
                                ),
                              )),
                          const SizedBox(height: 1.0),
                          BillingLayout(
                            priceDetailResponse: priceDetailResponse,
                          ),
                        ],
                      ))
                ],
              ),
            )),
            Visibility(
                visible: (totalItemCount != 0),
                child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Visibility(
                            visible:
                                false, //coupons != null && coupons.length>0,
                            child: Column(
                              children: [
                                CouponsLayout(
                                  applied: _applied,
                                  appliedCoupon: _appliedCoupon,
                                  coupons: coupons,
                                  membershipPlanId: appliedPromotion
                                      ?.id, //selectedPackage?.id,
                                  onRemove: (packageCouponApplyRequest) {
                                    setState(() {
                                      if (_applied) {
                                        bloc.removePromotion(PromotionRequest(
                                          orderId: successCartListFCart
                                              ?.cartListResponse.data?.orderId,
                                          // membershipPlanId: successCartListFCart
                                          //     ?.cartListResponse
                                          //     ?.data
                                          //     ?.membershipPlan
                                          //     ?.id,
                                          promo_id: null,
                                        ));
                                      }
                                      _applied = false;
                                      _appliedCoupon = null;
                                    });
                                  },
                                  onApply: (packageCouponApplyRequest) {
                                    _applied = true;
                                    _appliedCoupon =
                                        packageCouponApplyRequest.coupon;
                                    if (packageCouponApplyRequest
                                            .coupon?.applyAllowed ==
                                        true) {
                                      MixpanelController().apply_coupon(
                                          packageCouponApplyRequest
                                                  .coupon?.code ??
                                              "",
                                          successCartListFCart?.cartListResponse
                                                  .data?.totalItems
                                                  .toString() ??
                                              "");
                                      bloc.applyPromotion(PromotionRequest(
                                        orderId: successCartListFCart
                                            ?.cartListResponse.data?.orderId,
                                        // membershipPlanId: successCartListFCart
                                        //     ?.cartListResponse
                                        //     ?.data
                                        //     ?.membershipPlan
                                        //     ?.id,
                                        promo_id: packageCouponApplyRequest
                                            .coupon?.code,
                                      ));
                                    }
                                    // playLottie();
                                  },
                                ),
                              ],
                            )),
                        // const SizedBox(height: 10),
                        successCartListFCart?.cartListResponse.data?.coupon !=
                                    null &&
                                successCartListFCart
                                        ?.cartListResponse.data!.coupon !=
                                    []
                            ? SizedBox(height: 50, child: getViewPager())
                            : const SizedBox.shrink(),
                        successCartListFCart?.cartListResponse.data?.coupon !=
                                    null &&
                                successCartListFCart
                                        ?.cartListResponse.data!.coupon !=
                                    []
                            ? DotsIndicator(
                                dotsCount: successCartListFCart!
                                    .cartListResponse.data!.coupon!.length,
                                position: _currentPage,
                                decorator: DotsDecorator(
                                  activeColor: AppColors.main.withOpacity(.6),
                                ),
                              )
                            : const SizedBox.shrink(),
                        GenericButtonGoToCart(
                          leftString: null,
                          leftContainer: genericButtonContainer,
                          right: Constants.placeOrder,
                          onPressed: () {
                            var data =
                                successCartListFCart?.cartListResponse.data;
                            if (data?.totalItems == 1 &&
                                data?.totalPrice == 0) {
                              if (data?.items?.isNotEmpty == true) {
                                for (var i in data!.items!) {
                                  bloc.placeOrder(false);
                                  break;
                                }
                              }
                            } else {
                              bloc.placeOrder(useWallet);
                            }
                          },
                          width: double.infinity,
                        ),
                        // const SizedBox(height: 10),
                      ],
                    )))
          ],
        ),
        Visibility(visible: lottieVisible, child: couponAppliedLottie())
      ],
    );
  }

  setTextForGenericButton(CartData? data) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        successCartListFCart?.cartListResponse.data?.coupon = data?.coupon;
        successCartListFCart?.cartListResponse.data?.appliedPromotion =
            data?.appliedPromotion;
      });
    });
    totalItemCount = data?.totalItems ?? 0;
  }

  setFinalPrice() {
    genericButtonContainer = Common.textForButton(
        priceDetailResponse?.data?.totalItems.toString(),
        priceDetailResponse?.data?.totalMarketPrice.toString(),
        priceDetailResponse?.data?.totalPrice.toString(),
        false);
  }

  int _currentPage = 0;
  getViewPager() {
    var items = successCartListFCart?.cartListResponse.data?.coupon;
    if (items != null) {
      return PageView.builder(
          controller: _controller,
          itemCount: items.length,
          onPageChanged: (index) {
            setState(() {
              _currentPage = index;
            });
          },
          itemBuilder: (context, index) {
            var applyallowed = items[index].applyAllowed == true;
            bool applied = successCartListFCart
                        ?.cartListResponse.data?.appliedPromotion?.id ==
                    items[index].id
                ? true
                : false;
            return Container(
              margin: const EdgeInsets.all(5),
              decoration: Common.getBoxDecoration(
                  AppColors.white, 5.0, AppColors.greyLight),
              child: Padding(
                padding:
                    const EdgeInsets.only(left: 2, right: 2, top: 2, bottom: 2),
                child: Row(
                  children: [
                    Container(
                      decoration: Common.getBoxDecoration(
                          AppColors.main.withOpacity(.6), 5.0, AppColors.main),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Text(
                          items[index].code ?? "",
                          style: Common.textStyle(Fontsize.normal,
                              AppColors.white, FontWeight.normal),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Expanded(
                        child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Text(
                                applied
                                    ? "Applied !!"
                                    : items[index].text ?? "",
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: Common.textStyle(Fontsize.normal1_1,
                                    couponColor, FontWeight.normal)))),
                    const SizedBox(height: 30),
                    InkWell(
                      onTap: () {
                        setState(() {
                          if (applied) {
                            bloc.removePromotion(PromotionRequest(
                              orderId: successCartListFCart
                                  ?.cartListResponse.data?.orderId,
                              promo_id: null,
                            ));
                          } else {
                            if (applyallowed) {
                              MixpanelController().apply_coupon(
                                  items[index].code ?? "",
                                  successCartListFCart
                                          ?.cartListResponse.data?.totalItems
                                          .toString() ??
                                      "");
                              // playLottie();
                              bloc.applyPromotion(PromotionRequest(
                                orderId: successCartListFCart
                                    ?.cartListResponse.data?.orderId,
                                promo_id: items[index].id,
                              ));
                            }
                          }
                          couponApplied = !couponApplied;
                          textCoupon();
                        });
                      },
                      child: Text(applied ? "REMOVE" : "APPLY",
                          style: Common.textStyle(
                              Fontsize.normal1,
                              applyallowed
                                  ? AppColors.main
                                  : AppColors.grey.withOpacity(0.5),
                              FontWeight.bold)),
                    )
                  ],
                ),
              ),
            );
          });
    } else {
      return null;
    }
  }

  textCoupon() {
    if (couponApplied) {
      couponText = "SAVE20 APPLIED";
      couponColor = AppColors.white;
      couponAction = "REMOVE";
    } else {
      couponText = "SAVE20";
      couponColor = AppColors.grey;
      couponAction = "APPLY";
    }
  }

  getItemsList() {
    var item = successCartListFCart?.cartListResponse.data?.items;
    if (item == null || item.isEmpty) {
      //return const Center(child: Text("no items found in cart"),);
      return emptyScreen();
    } else {
      return ListView.builder(
          itemCount: item.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                // padding: EdgeInsets.all(5),
                decoration: Common.getBoxDecoration(
                    AppColors.white, 10.0, AppColors.greyLight),
                child: Row(
                  children: [
                    Container(
                        decoration: Common.getBoxDecoration(
                            AppColors.white, 10.0, AppColors.greyLight),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            width: 80,
                            fit: BoxFit.fill,
                            imageUrl: item[index].image ?? "",
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.main,
                              ),
                            ),
                            errorWidget: (context, url, error) => Image.asset(
                              'assets/images/place_holder.png',
                              width: 30,
                              height: 30,
                              fit: BoxFit.fill,
                            ),
                          ),
                        )),
                    const SizedBox(width: 20),
                    Expanded(
                        child: Padding(
                            padding: const EdgeInsets.all(0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item[index].name ?? "",
                                    style: const TextStyle(
                                        fontSize: Fontsize.normal1,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 5),
                                Text('${Common().getWeight(item[index])}',
                                    //"${item[index].price?.weight} ${item[index].price?.unit}",
                                    style: Common.textStyle(Fontsize.normal1,
                                        AppColors.grey, FontWeight.normal)),
                                const SizedBox(height: 5),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                        "₹${item[index].price?.price.toString() ?? "-"}",
                                        style: Common.textStyle(
                                            Fontsize.normal1,
                                            Colors.black,
                                            FontWeight.normal)),
                                    const SizedBox(width: 5),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: Text(
                                          "₹${item[index].price?.marketPrice.toString() ?? ""}",
                                          style: const TextStyle(
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              fontSize: Fontsize.normal2,
                                              fontFamily: 'Ubuntu',
                                              color: AppColors.grey,
                                              fontWeight: FontWeight.normal)),
                                    )
                                  ],
                                )
                              ],
                            ))),
                    const SizedBox(height: 30),
                    getOperators(item, index),
                    const SizedBox(
                      width: 0,
                      height: 30,
                    ),
                  ],
                ),
              ),
            );
          });
    }
  }

  // getRecommendedList(Membership? m) {
  //   var item = successCartListFCart?.cartListResponse.data?.recommendation;
  //   var membershipActive = m?.status == Constants.active;
  //   bool visible = item?.isNotEmpty == true;
  //   if (item != null) {
  //     return Visibility(
  //         visible: visible,
  //         child: SizedBox(
  //           height: MediaQuery.of(context).size.height * 0.29,
  //           child: ListView.builder(
  //             scrollDirection: Axis.horizontal,
  //             itemCount: item.length,
  //             padding: EdgeInsets.zero,
  //             shrinkWrap: true,
  //             itemBuilder: (context, index) {
  //               return Row(
  //                 children: [
  //                   ProductCard(
  //                     membershipActive:
  //                         true, //membershipActive,//TODO SENDING DEFAULT TRUE
  //                     onChangedDailyVeg: (value) {},
  //                     products: item[index],
  //                     enableDailyVegCheckbox: false,
  //                     addToCart: (addToCart) {
  //                       fromRecommended = true;
  //                       MixpanelController().product_added_from_recommendation(
  //                           item[index].name ?? "");
  //                       bloc.addToCart(addToCart);
  //                     },
  //                     keepDynamicWidth: false,
  //                   ),
  //                   const SizedBox(
  //                     width: 5,
  //                   )
  //                 ],
  //               );
  //             },
  //           ),
  //         ));
  //   }
  // }

  getRecommendedList(home.Membership? m) {
    var item = successCartListFCart?.cartListResponse.data?.recommendation;
    var membershipActive = m?.status == Constants.active;
    bool visible = item?.isNotEmpty == true;
    if (item != null) {
      return Visibility(
          visible: visible,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.29,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: item.length,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    ProductCard(
                      membershipActive:
                      true, //membershipActive,//TODO SENDING DEFAULT TRUE
                      onChangedDailyVeg: (value) {},
                      products: item[index],
                      enableDailyVegCheckbox: false,
                      addToCart: (addToCart) {
                        fromRecommended = true;
                        MixpanelController().product_added_from_recommendation(
                            item[index].name ?? "");
                        bloc.addToCart(addToCart);
                      },
                      keepDynamicWidth: false,
                    ),
                    const SizedBox(
                      width: 5,
                    )
                  ],
                );
              },
            ),
          ));
    }
  }
  void toggleCheckbox(bool value) {
    setState(() {
      isChecked = value;
    });
  }

  removeFromList(String? toBeRemovedProdId) {
    setState(() {
      var items = successCartListFCart?.cartListResponse.data?.items;
      if (items != null) {
        for (var i in items) {
          if (i.productId == toBeRemovedProdId) {
            items.remove(i);
            break;
          }
        }
      }
    });
  }

  removeMember() {
    setState(() {
      successCartListFCart?.cartListResponse.data?.membershipPlan = null;
    });
  }

  getOperators(List<Products> items, int index) {
    Products cartData = items[index];
    if (cartData.category == Constants.daily) {
      return InkWell(
        child: const Text(Constants.remove,
            style: TextStyle(
                color: AppColors.main,
                fontSize: Fontsize.normal1,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.w500)),
        onTap: () {
          bloc.removeFromCart(AddToCartRequest(
              item: ItemRequest(productId: cartData.productId)));
          cartData.count = cartData.count! - 1;
          removeFromList(cartData.productId);
        },
      );
    } else {
      return Row(
        children: [
          InkWell(
            child: Container(
              padding: EdgeInsets.all(10),
              child: Image.asset('assets/images/ic_cart_minus.png',
                  width: 20, height: 20),
            ),
            onTap: () {
              if (cartData.count! > 0) {
                bloc.removeFromCart(AddToCartRequest(
                    item: ItemRequest(productId: cartData.productId)));
                setState(() {
                  cartData.count = cartData.count! - 1;
                  if (cartData.count == 0) {
                    removeFromList(cartData.productId);
                  }
                });
              }
            },
          ),
          const SizedBox(width: 0),
          Text(cartData.count.toString() ?? "",
              style: const TextStyle(
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.normal)),
          const SizedBox(width: 0),
          InkWell(
            child: Container(
              padding: EdgeInsets.all(10),
              child: Image.asset('assets/images/ic_cart_plus.png',
                  width: 20, height: 20),
            ),
            onTap: () {
              bloc.addToCart(AddToCartRequest(
                  item: ItemRequest(productId: cartData.productId)));
              cartData.count = cartData.count! + 1;
            },
          ),
        ],
      );
    }
  }

  List<Widget> pageIndicator() {
    List<Widget> indicators = [];
    for (int i = 0; i < 2; i++) {
      indicators.add(Container(
        width: 8.0,
        height: 8.0,
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == i ? AppColors.main : Colors.grey),
      ));
    }
    return indicators;
  }

  membershipRenewal(Plans? packagesData) {
    return Container(
      color: AppColors.white,
      child: Stack(
        children: [
          Positioned(
            top: 5,
            left: 0,
            child: Container(
              child: Image.asset('assets/images/ic_info_orange.png'),
              height: 20,
              width: 20,
            ),
          ),
          Row(
            children: [
              const SizedBox(width: 25),
              Flexible(
                child: Text(packagesData?.renewableNotes ?? "",
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                        fontSize: Fontsize.normal1_1,
                        fontFamily: 'Ubuntu',
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontStyle: FontStyle.italic)),
              ),
            ],
          ),
        ],
      ),
    );
    /*return Container(
        color: AppColors.white,
        child:
        Row(
          children: [
            SizedBox(
              child: Align(
                alignment: Alignment.topLeft,
                child: Image.asset('assets/images/ic_info_orange.png'),
              ),
              height: 20,
              width: 20,
            ),
            const SizedBox(width: 5),
            Flexible(
              child: Text(packagesData?.notes??"",
                  textAlign: TextAlign.start,
                  style: Common.textStyle(Fontsize.normal1_1, AppColors.grey, FontWeight.normal)),
            )
          ],
        )
    );*/
  }

  openBottomSheet(PaymentStatusScreen layout) {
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

  openBottomSheetForRemovingMembership(RemoveMembershipPopup layout) {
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
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Align(
          alignment: Alignment.center,
          child: Column(
            children: [
              SizedBox(
                height: 160,
              ),
              Image.asset(
                'assets/images/ic_order_icon.png',
                width: 70,
              ),
              SizedBox(
                height: 20,
              ),
              const Text(Constants.noItemsFoundInCart,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      color: AppColors.grey,
                      fontSize: Fontsize.normal1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.normal)),
              SizedBox(
                height: 20,
              ),
              Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(40)),
                  color: AppColors.main,
                ),
                child: InkWell(
                  child: const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(Constants.orderNow,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColors.white,
                            fontSize: Fontsize.normal1,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.normal)),
                  ),
                  onTap: () {
                    Navigator.pop(context, somethingChanged);
                    /*WidgetsBinding.instance.addPostFrameCallback((_) =>
                      Navigator.pushNamedAndRemoveUntil(context, Routes.homeScreen, (route) => false));*/
                  },
                ),
              )
            ],
          ),
        ));
  }

  couponAppliedLottie() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Lottie.asset('assets/lottie/coupon.json',
          fit: BoxFit.fitHeight,
          repeat: false,
          controller: _lottieController, onLoaded: (c) {
        _lottieController
          ..duration = c.duration
          ..forward();
      }),
    );
  }

  playLottie() {
    // setState(() {
    //
    // });
    _lottieController.reset();
    _lottieController.forward();
    lottieVisible = true;
    Timer(Duration(seconds: lottiePlayDuration), () {
      setState(() {
        lottieVisible = false;
      });
    });
  }
}
