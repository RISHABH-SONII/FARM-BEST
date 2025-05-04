import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:math';

import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/ui/announcement/remote_popup_layout.dart';
import 'package:bakulfresh/ui/category/category_screen.dart';
import 'package:bakulfresh/ui/category/search/category_search_screen.dart';
import 'package:bakulfresh/ui/feedback/feedback_screen.dart';
import 'package:bakulfresh/ui/home/home_cubit.dart';
import 'package:bakulfresh/ui/home/home_state.dart';
import 'package:bakulfresh/ui/home/product_category/product_category_layout.dart';
import 'package:bakulfresh/ui/home/renew/renew_layout.dart';
import 'package:bakulfresh/ui/home/timeline/timeline_layout.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/kommunicateHelper.dart';
import 'package:bakulfresh/utils/testVideoPlayer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:marquee/marquee.dart';

import '../../di/di_module.dart';
import '../../model/home/home_response.dart';
import '../../model/login/verifyOtp_response.dart';
import '../../utils/AudioPlayerService.dart';
import '../../utils/VideoPlayerService.dart';
import '../../utils/app_update_helper.dart';
import '../../utils/common.dart';
import '../../utils/font_size.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../menu/menu_screen.dart';
import '../paymentStatus/payment_status_screen.dart';
import 'cheapestProduct/chepeast_product_layout.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> with TickerProviderStateMixin {
  AudioPlayerService _audioPlayerService = AudioPlayerService();
  final bloc = getIt<HomeCubit>();
  var membershipActive = true; //false;
  var showDailyBanner = false;
  SuccessHome? successHome;
  final PageController bannerPageController = PageController();
  final PageController testimonyPageController = PageController();
  int bannerPage = 0;
  int testimonyPage = 0;
  var timer;
  var once = false;
  String? displayOrderId;
  String? deliveryDate;
  bool? buyingMembership;
  bool? buyingVeg;
  bool? walletDeposit;
  bool buttonClicked = false;
  var canAddToCart = false;
  AnimationController? _controller = null;

  @override
  void initState() {
    super.initState();
    once = true;
    bloc.getInitial();
    WidgetsFlutterBinding.ensureInitialized();
    //bloc.getHome();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 10), // Adjust the duration as needed
    )..repeat();

    WidgetsBinding.instance.addObserver(LifecycleEventHandler(
        resumeCallBack: () async => setState(() {
              AppUpdateHelper().fetchAndUseRemoteConfig(context, null);
            }),
        detachedCallBack: () async {}));

    checkForAnyPendingTransaction();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: BlocProvider<HomeCubit>.value(
          value: getIt<HomeCubit>(),
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: Common.getCommonAppBar(),
            body: SingleChildScrollView(
              child:
                  BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
                if (state is InitialHome) {
                  bloc.getHome();
                } else if (state is SuccessPaymentStatus) {
                  switch (state.paymentStatusResponse.data?.status) {
                    case Constants.PAYMENT_ERROR:
                      WidgetsBinding.instance
                          .addPostFrameCallback((_) => openBottomSheet(
                                  PaymentStatusScreen(
                                      status: Constants.paymentFailed,
                                      orderId: displayOrderId ?? "",
                                      okGotIt: (value) {
                                        buttonClicked = true;
                                        Navigator.pop(context);
                                      }), (value) {
                                Navigator.pop(context);
                              }));
                      break;
                    case Constants.PAYMENT_FAILED:
                      WidgetsBinding.instance
                          .addPostFrameCallback((_) => openBottomSheet(
                                  PaymentStatusScreen(
                                      status: Constants.paymentFailed,
                                      orderId: displayOrderId ?? "",
                                      okGotIt: (value) {
                                        buttonClicked = true;
                                        Navigator.pop(context);
                                      }), (value) {
                                Navigator.pop(context);
                              }));
                      break;
                    case Constants.PAYMENT_PENDING:
                      WidgetsBinding.instance
                          .addPostFrameCallback((_) => openBottomSheet(
                                  PaymentStatusScreen(
                                      status: Constants.paymentProcessing,
                                      orderId: displayOrderId ?? "",
                                      okGotIt: (value) {
                                        buttonClicked = true;
                                        //checkForAnyPendingTransaction();
                                        Navigator.pop(context);
                                      }), (value) {
                                Navigator.pop(context);
                              }));
                      break;
                    case Constants.PAYMENT_SUCCESS:
                      WidgetsBinding.instance
                          .addPostFrameCallback((_) => openBottomSheet(
                                  PaymentStatusScreen(
                                      deliveryDate: deliveryDate ?? "",
                                      status: decideMessage(),
                                      orderId: displayOrderId ?? "",
                                      okGotIt: (value) {
                                        buttonClicked = true;
                                        Navigator.pop(context);
                                      }), (value) {
                                Navigator.pop(context);
                              }));
                      break;
                  }
                  getIt<SharedPref>().removeOrderId();
                  //getIt<SharedPref>().removePendingPaymentData();
                  bloc.getHome();
                } else if (state is ErrorPaymentStatus) {
                  getIt<SharedPref>().removeOrderId();
                  //getIt<SharedPref>().removePendingPaymentData();
                  bloc.getHome();
                } else if (state is SuccessAddFHome) {
                  bloc.getHome();
                  Common.showToast("Item Added");
                  navigate("open_cart");
                } else if (state is SuccessHome) {
                  successHome = state;

                  if (state.homeResponse.data?.dailyBanner != null) {
                    showDailyBanner = true;
                  } else {
                    showDailyBanner = false;
                  }

                  if (state.homeResponse.data?.membership?.status ==
                      Constants.active) {
                    membershipActive = true;
                  } else {
                    membershipActive = false;
                  }

                  if (once) {
                    once = false;
                    //startCountdownForMidnight(1693237841);
                    startCountdownForMidnight(state);
                    startAutoScrollBanner(
                        state.homeResponse.data?.onboardingBanner?.length ?? 0);
                    startAutoScrollTestimony(
                        state.homeResponse.data?.testimony?.length ?? 0);

                    if (successHome?.homeResponse.data?.orderFeedback != null) {
                      /*WidgetsBinding.instance.addPostFrameCallback((_) =>
                              openFeedbackBottomSheet(
                                  FeedbackScreen(
                                    orderFeedback: successHome?.homeResponse.data?.orderFeedback,
                                    status: FeedbackScreen.init,
                                  )
                              )
                          );*/
                    }
                    if (state.homeResponse.data!.user!.address!.flatNumber ==
                            null &&
                        state.homeResponse.data!.user!.address!.type == null) {
                      WidgetsBinding.instance.addPostFrameCallback((_) =>
                          Navigator.pushNamed(context, Routes.addressScreen));
                    }
                    // KommunicateHelper().login(
                    //   successHome?.homeResponse.data?.user?.id ?? "",
                    //   successHome?.homeResponse.data?.user?.name ?? "",
                    //   successHome?.homeResponse.data?.user?.mobileNumber ?? "",
                    //   successHome?.homeResponse.data?.user?.name ?? "",
                    //   successHome?.homeResponse.data?.user?.mobileNumber ?? "",
                    // );
                  }
                  getIt<SharedPref>()
                      .saveUser(state.homeResponse.data?.user ?? User());
                  getIt<SharedPref>().saveMembership(
                      state.homeResponse.data?.membership ?? Membership());
                  getIt<SharedPref>().saveReferalCode(
                      state.homeResponse.data?.user?.referralCode ?? "");
                  return Column(
                    children: [
                      SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 5,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 0, top: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      InkWell(
                                        child: Container(
                                            padding: EdgeInsets.all(5),
                                            child: Image.asset(
                                              'assets/images/ic_side_menu.png',
                                              width: 30,
                                              height: 30,
                                            )),
                                        onTap: () async {
                                          var somethingChanged =
                                              await Navigator.of(context)
                                                  .pushNamed(Routes.menuScreen);
                                          if (somethingChanged != null &&
                                              somethingChanged == true) {
                                            bloc.getHome();
                                          }
                                        },
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Expanded(
                                          child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Hello ${getUserName(state)}",
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  fontSize: Fontsize.heading1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight: FontWeight.w500)),
                                          /*Row(
                                                  children: [
                                                    InkWell(
                                                      child: nameText(state),
                                                      onTap: (){
                                                        */ /*WidgetsBinding.instance.addPostFrameCallback((_) =>
                                                            Navigator.of(context).pushNamed(Routes.addressScreen, arguments: null));*/ /*
                                                      },
                                                    ),
                                                    const SizedBox(width: 5,),
                                                    Image.asset('assets/images/ic_down_arrow.png',)
                                                  ],
                                                ),*/
                                        ],
                                      )),
                                      InkWell(
                                          child: Stack(
                                            children: [
                                              Positioned(
                                                  child: Image.asset(
                                                'assets/icons/ic_nav_cart.png',
                                                width: 32,
                                                height: 32,
                                                fit: BoxFit.cover,
                                                color: AppColors.main,
                                              )),
                                              Visibility(
                                                  visible: state
                                                              .homeResponse
                                                              .data
                                                              ?.cartBadge ==
                                                          0
                                                      ? false
                                                      : true,
                                                  child: Positioned(
                                                      right: 0,
                                                      child: Align(
                                                        alignment:
                                                            Alignment.topRight,
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                AppColors.green,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        70),
                                                          ),
                                                          padding:
                                                              EdgeInsets.all(3),
                                                          child: Text(
                                                              " ${state.homeResponse.data?.cartBadge.toString()} " ??
                                                                  "-",
                                                              style: const TextStyle(
                                                                  color:
                                                                      AppColors
                                                                          .white,
                                                                  fontSize:
                                                                      Fontsize
                                                                          .normal2,
                                                                  fontFamily:
                                                                      'Ubuntu',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500)),
                                                        ),
                                                      )))
                                            ],
                                          ),
                                          onTap: () async {
                                            navigate("open_cart");
                                          }),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      // Visibility(
                                      //     visible: (state
                                      //                 .homeResponse
                                      //                 .data
                                      //                 ?.user
                                      //                 ?.rewardCoins
                                      //                 ?.balance ??
                                      //             0) !=
                                      //         0,
                                      //     // visible: true,
                                      //     child: OutlinedButton(
                                      //       onPressed: () {
                                      //         WidgetsBinding.instance
                                      //             .addPostFrameCallback((_) =>
                                      //                 Navigator.of(context)
                                      //                     .pushNamed(
                                      //                         Routes.rewards));
                                      //       },
                                      //       style: Common.whiteOutlineStyle1(),
                                      //       child: Row(
                                      //         children: [
                                      //           Image.asset(
                                      //             'assets/images/ic_home_coins.png',
                                      //             width: 22,
                                      //             height: 22,
                                      //             fit: BoxFit.cover,
                                      //           ),
                                      //           const SizedBox(
                                      //             width: 5,
                                      //           ),
                                      //           Text(
                                      //               "${state.homeResponse.data?.user?.rewardCoins?.balance ?? 0}",
                                      //               style: const TextStyle(
                                      //                   color: AppColors.main,
                                      //                   fontSize:
                                      //                       Fontsize.normal1_1,
                                      //                   fontFamily: 'Ubuntu',
                                      //                   fontWeight:
                                      //                       FontWeight.w500))
                                      //         ],
                                      //       ),
                                      //     )),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          WidgetsBinding.instance
                                              .addPostFrameCallback((_) =>
                                                  Navigator.of(context)
                                                      .pushNamed(
                                                          Routes.wallet));
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20, vertical: 10),
                                          decoration: BoxDecoration(
                                            color:
                                                AppColors.main.withOpacity(.6),
                                            borderRadius:
                                                const BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(12),
                                                    bottomLeft:
                                                        Radius.circular(12)),
                                          ),
                                          child: Text(
                                              "₹${state.homeResponse.data?.user?.wallet?.balance?.round() ?? 0}",
                                              style: const TextStyle(
                                                  color: AppColors.white,
                                                  fontSize: Fontsize.normal1_1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight: FontWeight.w500)),
                                        ),
                                      ),
/*                                      OutlinedButton(
                                        onPressed: () {
                                          WidgetsBinding.instance
                                              .addPostFrameCallback((_) =>
                                                  Navigator.of(context)
                                                      .pushNamed(
                                                          Routes.wallet));
                                        },
                                        style: Common.whiteOutlineStyle(),
                                        child: Text(
                                            "₹${state.homeResponse.data?.user?.wallet?.balance?.round() ?? 0}",
                                            style: const TextStyle(
                                                color: AppColors.white,
                                                fontSize:
                                                    Fontsize.normal1_1,
                                                fontFamily: 'Ubuntu',
                                                fontWeight:
                                                    FontWeight.w500)),
                                      ),*/

                                      /*WidgetsBinding.instance.addPostFrameCallback((_) =>
                                                Navigator.of(context).pushNamed(Routes.cartScreen));*/ /*
                                            },
                                          ),
                                          const SizedBox(width: 15,),
                                          InkWell(
                                            child: Container(
                                              decoration: const BoxDecoration(
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(20),
                                                  bottomLeft: Radius.circular(20),
                                                ),
                                                color: AppColors.main,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(left: 13, top: 8, bottom: 8, right: 8),
                                                child: Text("₹${state.homeResponse.data?.user?.wallet?.balance??0}",
                                                  textAlign: TextAlign.center,
                                                  style: const TextStyle(
                                                      fontSize: Fontsize.normal1,
                                                      fontFamily: 'Ubuntu',
                                                      color: AppColors.white,
                                                      fontWeight: FontWeight.w500),
                                                ),
                                              ),
                                            ),
                                            onTap: (){
                                              WidgetsBinding.instance.addPostFrameCallback(
                                                      (_) => Navigator.of(context).pushNamed(Routes.wallet));
                                            },
                                          )*/
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                ],
                              ),
                            ),
                            Visibility(
                                visible: (state.homeResponse.data?.membership
                                        ?.membershipPlan?.displayTitle
                                        ?.toLowerCase()
                                        .contains("quarterly") ==
                                    true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  width: double.infinity,
                                  color: AppColors.main,
                                  child: _buildMarquee(),
                                )),
                            Visibility(
                                visible:
                                    state.homeResponse.data?.showRenewBanner ==
                                        true,
                                child: Column(
                                  children: [
                                    Container(
                                      color: AppColors.greyLight,
                                      height: 10,
                                    ),
                                    RenewLayout(
                                      successHome: state,
                                      onClicked: () {
                                        //navigate("open_membership");
                                      },
                                    )
                                  ],
                                )),
                            Visibility(
                                visible:
                                    state.homeResponse.data?.membershipOffer !=
                                        null,
                                child: Column(
                                  children: [
                                    const SizedBox(
                                      height: 0,
                                    ),
                                    /*Container(
                                        color: AppColors.greyLight,
                                        height: 10,
                                      ),*/
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Padding(
                                        padding:
                                            EdgeInsets.only(left: 3, right: 3),
                                        child: Common.getDottedBox(
                                            AppColors.main,
                                            15.0,
                                            AppColors.main,
                                            TimelineLayout(
                                              membershipOffer: state
                                                  .homeResponse
                                                  .data
                                                  ?.membershipOffer,
                                              onTimelineClick: () {
                                                /*MixpanelController().timeline_open_packages();
                                                  navigate("open_membership");*/
                                              },
                                              onAudioClick: () {
                                                /*if(state.homeResponse.data?.membershipOffer != null) {
                                                    _audioPlayerService.playLocalAudio(
                                                        state.homeResponse.data?.membershipOffer
                                                    );
                                                  } else {
                                                    Common.showToast("membership offer not found");
                                                  }*/
                                              },
                                            ))),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                  ],
                                )),

                            // first green banner
                            // Visibility(
                            //   visible: membershipActive || showDailyBanner,
                            //   child: Padding(
                            //       padding:
                            //           const EdgeInsets.only(left: 0, right: 0),
                            //       child: Column(
                            //         children: [
                            //           /*Container(
                            //                 color: AppColors.greyLight,
                            //                 height: 10,
                            //               ),*/
                            //           Padding(
                            //             padding: const EdgeInsets.all(5),
                            //             child: membershipCard(state),
                            //           ),
                            //           /*Container(
                            //                 color: AppColors.greyLight,
                            //                 height: 10,
                            //               ),*/
                            //         ],
                            //       )),
                            // ),

                            // Search bar
                            InkWell(
                              onTap: () async {
                                final result = await Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => CategorySearchScreen(
                                      membershipActive: membershipActive,
                                      allowedDailyOrder: successHome
                                              ?.homeResponse
                                              .data
                                              ?.allowedDailyOrder ??
                                          false,
                                    ),
                                  ),
                                );
                                if (result == true) bloc.getHome();
                              },
                              child: Container(
                                height: 50,
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: AppColors.main, width: 1.0),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.search,
                                        color: AppColors.grey, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      "Search fruits & vegetables...",
                                      style: TextStyle(
                                        color: AppColors.grey,
                                        fontFamily: 'Ubuntu',
                                        fontSize: Fontsize.normal1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // second dotted indexed banner
                            Visibility(
                                visible: checkBannerCondition(state),
                                child: Column(
                                  children: [
                                    Stack(
                                      children: [
                                        ExpandablePageView.builder(
                                          controller: bannerPageController,
                                          onPageChanged: (index) {
                                            WidgetsBinding.instance
                                                .addPostFrameCallback((_) {
                                              setState(() {
                                                bannerPage = index;
                                              });
                                            });
                                          },
                                          itemCount: state.homeResponse.data
                                                  ?.onboardingBanner?.length ??
                                              0,
                                          itemBuilder: (context, index) {
                                            var item = state.homeResponse.data
                                                ?.onboardingBanner?[index];
                                            return InkWell(
                                              child: Container(
                                                margin:
                                                    const EdgeInsets.all(10),
                                                decoration: const BoxDecoration(
                                                    color: AppColors.greyLight,
                                                    borderRadius:
                                                        BorderRadius.all(
                                                            Radius.circular(
                                                                20))),
                                                child: CachedNetworkImage(
                                                  imageUrl:
                                                      item?.imageUrl ?? "",
                                                  //fit: BoxFit.cover,
                                                  placeholder: (context, url) =>
                                                      const Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: AppColors.main,
                                                    ),
                                                  ),
                                                  errorWidget:
                                                      (context, url, error) =>
                                                          Image.asset(
                                                    'assets/images/place_holder.png',
                                                    width: 30,
                                                    height: 30,
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                              onTap: () {
                                                // if (membershipActive) {
                                                //   MixpanelController()
                                                //       .daily_vegetable_banner_clicked(
                                                //           item?.action ?? "");
                                                // } else {
                                                  MixpanelController()
                                                      .promotional_banner_clicked(
                                                          item?.action ?? "");
                                                // }
                                                navigate(item?.action ?? "");
                                              },
                                            );
                                          },
                                        ),
                                        //SizedBox(height: 240,)
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: bannerPageIndicator(state
                                              .homeResponse
                                              .data
                                              ?.onboardingBanner
                                              ?.length ??
                                          0),
                                    ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    Container(
                                      color: AppColors.greyLight,
                                      height: 10,
                                    )
                                  ],
                                )),

                            // Visibility(
                            //     visible: !membershipActive &&
                            //         showDailyBanner == false,
                            //     child: Column(
                            //       crossAxisAlignment: CrossAxisAlignment.start,
                            //       children: [
                            //         const SizedBox(
                            //           height: 10,
                            //         ),
                            //         Container(
                            //           padding: EdgeInsets.all(10),
                            //           child: const Text(
                            //             Constants.howBakulFreshWorks,
                            //             style: TextStyle(
                            //                 fontSize: Fontsize.heading1,
                            //                 fontFamily: 'Ubuntu',
                            //                 fontWeight: FontWeight.bold),
                            //           ),
                            //         ),
                            //         provideSteps(state),
                            //         Container(
                            //           color: AppColors.greyLight,
                            //           height: 10,
                            //         ),
                            //       ],
                            //     )),

                            const SizedBox(
                              height: 0,
                            ),

                            // Shop by Category
                            Visibility(
                              visible: state.homeResponse.data?.productCategories != null,
                              child: Column(
                                children: [
                                  ProductCategoryLayout(
                                    title: Constants.shop_by_category,
                                    categories: state.homeResponse.data?.productCategories ?? [],
                                    onViewAllTap: () {
                                      if ((state.homeResponse.data!.productCategories?.length ?? 0) > 0) {
                                        ProductCategories item = state.homeResponse.data!.productCategories![0];
                                        goToCartegories(0, state, item: item);
                                      }
                                    },
                                    onCategoryTap: (index, item) {
                                      MixpanelController().category_clicked(item.title ?? "");
                                      goToCartegories(index, state, item: item);
                                    },
                                    isHorizontal: true,
                                  ),
                                  Container(
                                    color: AppColors.greyLight,
                                    height: 10,
                                    margin: const EdgeInsets.only(top: 10),
                                  )
                                ],
                              ),
                            ),

                            //horizontal grid layout widget
                            // Visibility(
                            //   visible:
                            //       state.homeResponse.data?.productCategories !=
                            //           null,
                            //   child: Column(
                            //     children: [
                            //       Container(
                            //         height: 10,
                            //       ),
                            //       Padding(
                            //         padding: const EdgeInsets.symmetric(
                            //             horizontal: 10),
                            //         child: Row(
                            //           mainAxisAlignment:
                            //               MainAxisAlignment.spaceBetween,
                            //           children: [
                            //             const Text(
                            //               Constants.shop_by_category,
                            //               style: TextStyle(
                            //                 fontSize: Fontsize.normal1,
                            //                 fontFamily: 'Ubuntu',
                            //                 fontWeight: FontWeight.w500,
                            //               ),
                            //             ),
                            //             InkWell(
                            //               onTap: () {
                            //                 if ((state.homeResponse.data!.productCategories?.length ?? 0) > 0) {
                            //                   ProductCategories item = state.homeResponse.data!.productCategories![0];
                            //                   goToCartegories(0, state,item: item);
                            //                 }
                            //               },
                            //               child: const Text(
                            //                 Constants.viewall,
                            //                 style: TextStyle(
                            //                   color: AppColors.main,
                            //                   fontSize: Fontsize.normal2,
                            //                   fontFamily: 'Ubuntu',
                            //                   fontWeight: FontWeight.w500,
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //       const SizedBox(height: 10),
                            //       Padding(
                            //         padding: const EdgeInsets.symmetric(
                            //             horizontal: 10),
                            //         child: GridView.builder(
                            //           shrinkWrap: true,
                            //           physics:
                            //               const NeverScrollableScrollPhysics(),
                            //           gridDelegate:
                            //               const SliverGridDelegateWithFixedCrossAxisCount(
                            //             crossAxisCount: 3,
                            //             childAspectRatio: 0.9,
                            //             mainAxisSpacing: 10,
                            //             crossAxisSpacing: 10,
                            //           ),
                            //           itemCount: min(
                            //               3,
                            //               state.homeResponse.data!
                            //                   .productCategories!.length),
                            //           itemBuilder: (context, index) {
                            //             ProductCategories item = state
                            //                 .homeResponse
                            //                 .data!
                            //                 .productCategories![index + 1];
                            //             return Container(
                            //               decoration: BoxDecoration(
                            //                 border: Border.all(
                            //                     color: AppColors.platinum,
                            //                     width: 1.0),
                            //                 borderRadius:
                            //                     BorderRadius.circular(8),
                            //               ),
                            //               child: InkWell(
                            //                 onTap: () {
                            //                   MixpanelController()
                            //                       .category_clicked(
                            //                           item.title ?? "");
                            //                   goToCartegories(
                            //                       index, state,item: item);
                            //                 },
                            //                 child: Column(
                            //                   children: [
                            //                     Expanded(
                            //                       child: Padding(
                            //                         padding:
                            //                             const EdgeInsets.all(8),
                            //                         child: ClipRRect(
                            //                           borderRadius:
                            //                               BorderRadius.circular(
                            //                                   6),
                            //                           child: CachedNetworkImage(
                            //                             imageUrl:
                            //                                 item.image ?? "",
                            //                             fit: BoxFit.cover,
                            //                             width: double.infinity,
                            //                             placeholder:
                            //                                 (context, url) =>
                            //                                     const Center(
                            //                               child:
                            //                                   CircularProgressIndicator(
                            //                                 color:
                            //                                     AppColors.main,
                            //                               ),
                            //                             ),
                            //                             errorWidget: (context,
                            //                                     url, error) =>
                            //                                 Image.asset(
                            //                               'assets/images/place_holder.png',
                            //                               fit: BoxFit.cover,
                            //                             ),
                            //                           ),
                            //                         ),
                            //                       ),
                            //                     ),
                            //
                            //                     // This Text is not used because image containe the text already
                            //                     // Padding(
                            //                     //   padding: const EdgeInsets.only(bottom: 10),
                            //                     //   child: Text(
                            //                     //     item.title ?? "",
                            //                     //     textAlign: TextAlign.center,
                            //                     //     maxLines: 1,
                            //                     //     overflow: TextOverflow.ellipsis,
                            //                     //     style: const TextStyle(
                            //                     //       color: AppColors.sonic_silver,
                            //                     //       fontSize: Fontsize.normal2,
                            //                     //       fontFamily: 'Ubuntu',
                            //                     //       fontWeight: FontWeight.w400,
                            //                     //     ),
                            //                     //   ),
                            //                     // ),
                            //                   ],
                            //                 ),
                            //               ),
                            //             );
                            //           },
                            //         ),
                            //       ),
                            //       Container(
                            //         color: AppColors.greyLight,
                            //         height: 10,
                            //         margin: const EdgeInsets.only(top: 10),
                            //       ),
                            //     ],
                            //   ),
                            // ),

                           // vertical grid layout widget
                           //  Visibility(
                           //    visible: state.homeResponse.data?.productCategories != null,
                           //    child: Column(
                           //      children: [
                           //        Container(height: 10),
                           //        Padding(
                           //          padding: const EdgeInsets.symmetric(horizontal: 10),
                           //          child: Row(
                           //            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           //            children: [
                           //              const Text(
                           //                Constants.shop_by_category,
                           //                style: TextStyle(
                           //                  fontSize: Fontsize.normal1,
                           //                  fontFamily: 'Ubuntu',
                           //                  fontWeight: FontWeight.w500,
                           //                ),
                           //              ),
                           //              InkWell(
                           //                onTap: () {
                           //                  if ((state.homeResponse.data!.productCategories?.length ?? 0) > 0) {
                           //                    ProductCategories item = state
                           //                        .homeResponse
                           //                        .data!
                           //                        .productCategories![0];
                           //                    goToCartegories(0, state,item: item);
                           //                  }
                           //                },
                           //                child: const Row(
                           //                  children: [
                           //                    Text(
                           //                      Constants.viewall,
                           //                      style: TextStyle(
                           //                        color: AppColors.main,
                           //                        fontSize: Fontsize.normal2,
                           //                        fontFamily: 'Ubuntu',
                           //                        fontWeight: FontWeight.w500,
                           //                      ),
                           //                    ),
                           //                  ],
                           //                ),
                           //              ),
                           //            ],
                           //          ),
                           //        ),
                           //        const SizedBox(height: 10),
                           //        Padding(
                           //          padding: const EdgeInsets.symmetric(horizontal: 10),
                           //          child: GridView.builder(
                           //            shrinkWrap: true,
                           //            physics: const NeverScrollableScrollPhysics(),
                           //            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                           //              crossAxisCount: 2, // Changed to 2 for vertical layout
                           //              childAspectRatio: 0.5, // Adjust this for item proportions
                           //              mainAxisSpacing: 10,
                           //              crossAxisSpacing: 10,
                           //              mainAxisExtent: 180, // You can set fixed height for items
                           //            ),
                           //            itemCount: min(
                           //              6, // Show minimum 6 items
                           //              state.homeResponse.data!.productCategories!.length,
                           //            ),
                           //            itemBuilder: (context, index) {
                           //              ProductCategories item = state
                           //                  .homeResponse
                           //                  .data!
                           //                  .productCategories![index+1];
                           //              return Container(
                           //                decoration: BoxDecoration(
                           //                  border: Border.all(color: AppColors.platinum, width: 1.0),
                           //                  borderRadius: BorderRadius.circular(8),
                           //                ),
                           //                child: InkWell(
                           //                  onTap: () {
                           //                    MixpanelController().category_clicked(item.title ?? "");
                           //                    goToCartegories(index, state,item: item);
                           //                    // goToCartegories(index, item, state);
                           //                  },
                           //                  child: Column(
                           //                    children: [
                           //                      Expanded(
                           //                        child: Padding(
                           //                          padding: const EdgeInsets.all(8),
                           //                          child: ClipRRect(
                           //                            borderRadius: BorderRadius.circular(6),
                           //                            child: CachedNetworkImage(
                           //                              imageUrl: item.image ?? "",
                           //                              fit: BoxFit.cover,
                           //                              width: double.infinity,
                           //                              placeholder: (context, url) => const Center(
                           //                                child: CircularProgressIndicator(
                           //                                  color: AppColors.main,
                           //                                ),
                           //                              ),
                           //                              errorWidget: (context, url, error) => Image.asset(
                           //                                'assets/images/place_holder.png',
                           //                                fit: BoxFit.cover,
                           //                              ),
                           //                            ),
                           //                          ),
                           //                        ),
                           //                      ),
                           //                    ],
                           //                  ),
                           //                ),
                           //              );
                           //            },
                           //          ),
                           //        ),
                           //        Container(
                           //          color: AppColors.greyLight,
                           //          height: 10,
                           //          margin: const EdgeInsets.only(top: 10),
                           //        ),
                           //      ],
                           //    ),
                           //  ),


                            //deal of the day
                            Visibility(
                                visible: state.homeResponse.data?.deal != null,
                                child: Column(
                                  children: [
                                    Container(
                                      height: 10,
                                    ),
                                    Container(
                                        alignment: Alignment.centerLeft,
                                        padding: const EdgeInsets.only(
                                            left: 10, bottom: 10),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            const Text(
                                              Constants.deal_of_the_day,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(bottom:2.0),
                                              child: Text(
                                                state.homeResponse.data?.deal?.subText ?? "",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                    color: AppColors.main,
                                                    fontSize: Fontsize.normal2_2,
                                                    fontFamily: 'Ubuntu',
                                                    fontWeight:
                                                        FontWeight.normal),
                                              ),
                                            )
                                          ],
                                        )),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, right: 10, bottom: 10),
                                      child: Stack(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.platinum,
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(10.0),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Stack(
                                                    children: [
                                                      //Image
                                                      ClipRRect(
                                                        borderRadius: BorderRadius.circular(6),
                                                        child: CachedNetworkImage(
                                                          width: MediaQuery.of(context).size.width > 600 ? MediaQuery.of(context).size.width * 0.5 : MediaQuery.of(context).size.width * 0.3,
                                                          imageUrl: state.homeResponse.data?.deal?.image ?? "",
                                                          placeholder: (context, url) => const Center(
                                                            child: CircularProgressIndicator(
                                                              color: AppColors.main,
                                                            ),
                                                          ),
                                                          errorWidget: (context, url, error) =>
                                                              Image.asset('assets/images/place_holder.png',
                                                            width: 30,
                                                            height: 30,
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      //countDown
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(6),
                                                            bottomRight: Radius.circular(6),
                                                          ),
                                                          color: (state.homeResponse.data?.deal?.active == false || !canAddToCart)
                                                              ? AppColors.greyLight6
                                                              : AppColors.main.withOpacity(.6),
                                                        ),
                                                        child: Padding(
                                                          padding: const EdgeInsets.all(5),
                                                          child: Text(
                                                            countdown,
                                                            style: const TextStyle(color: AppColors.white,
                                                                fontSize: Fontsize.normal3,
                                                                fontWeight: FontWeight.w400),
                                                          ),
                                                        ),
                                                      ),

                                                            //  Stack(
                                                            // alignment: Alignment.center,
                                                            // children: [
                                                            //   ClipRRect(
                                                            //     borderRadius: const BorderRadius.only(topLeft: Radius.circular(6)),
                                                            //     child: Image.asset('assets/images/ic_discount_green_bg.png',
                                                            //       width: 30,
                                                            //       height: 30,
                                                            //       fit: BoxFit.fill,
                                                            //     ),
                                                            //   ),
                                                            //   Text( "%",
                                                            //     maxLines: 1,
                                                            //     overflow: TextOverflow.ellipsis,
                                                            //     style: const TextStyle(
                                                            //         color: AppColors.white,
                                                            //         fontSize: Fontsize.normal1_1,
                                                            //         fontFamily: 'Ubuntu',
                                                            //         fontWeight: FontWeight.w700),
                                                            //   ),
                                                            // ],),
                                                    ],
                                                  ),
                                                  const SizedBox(
                                                    width: 10,
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Text(state.homeResponse.data?.deal?.name ?? "",
                                                          maxLines: 2,
                                                          overflow: TextOverflow.ellipsis,
                                                          style: const TextStyle(fontSize: Fontsize.normal1,
                                                              fontFamily: 'Ubuntu',
                                                              fontWeight: FontWeight.w700),
                                                        ),
                                                        const SizedBox(
                                                          height: 5,
                                                        ),
                                                        Text(dealOfTheDayCondition(state),
                                                          style: const TextStyle(
                                                              color: AppColors.grey,
                                                              fontSize: Fontsize.normal2,
                                                              fontFamily: 'Ubuntu',
                                                              fontWeight: FontWeight.w400),
                                                        ),
                                                        const SizedBox(
                                                          height: 5,
                                                        ),
                                                        Align(
                                                          alignment: Alignment.centerRight,
                                                          child: Container(
                                                            padding: const EdgeInsets.only(left: 0, top: 2, right: 13, bottom: 2),
                                                            child: Row(
                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                              children: [
                                                                Text(
                                                                  "₹${state.homeResponse.data?.deal?.price}",
                                                                  style: const TextStyle(color: AppColors.black,
                                                                      fontSize: Fontsize.normal1,
                                                                      fontFamily: 'Ubuntu',
                                                                      fontWeight: FontWeight.w700),
                                                                ),
                                                                const SizedBox(
                                                                  width: 2,
                                                                ),
                                                                Text("₹${state.homeResponse.data?.deal?.marketPrice}",
                                                                    textAlign: TextAlign.start,
                                                                    style: const TextStyle(
                                                                        decoration: TextDecoration.lineThrough,
                                                                        decorationColor: AppColors.sonic_silver,
                                                                        letterSpacing: 0.005,
                                                                        fontSize: Fontsize.normal2,
                                                                        fontFamily: 'Ubuntu',
                                                                        color: AppColors.sonic_silver,
                                                                        fontWeight: FontWeight.w400),
                                                                ),

                                                                // Container(
                                                                //       padding:
                                                                //           EdgeInsets.all(
                                                                //               5),
                                                                //       decoration: Common.getBoxDecoration(
                                                                //           AppColors
                                                                //               .green,
                                                                //           10.0,
                                                                //           AppColors
                                                                //               .green),
                                                                //       child:
                                                                //           Row(
                                                                //         children: [
                                                                //            const Text(
                                                                //               ' ${Constants.withRewardsCoin}',
                                                                //               textAlign: TextAlign.start,
                                                                //               style: TextStyle(letterSpacing: 0.005, fontSize: Fontsize.normal3_1, fontFamily: 'Ubuntu', color: AppColors.main, fontStyle: FontStyle.italic, fontWeight: FontWeight.w400))
                                                                //         ],
                                                                //       ),
                                                                //     )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  InkWell(
                                                    child: Container(
                                                      width: 60,
                                                      decoration: Common.getBoxDecoration(AppColors.white, 4.0, AppColors.platinum),
                                                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                                                      margin: const EdgeInsets.symmetric(vertical: 10),
                                                      child: Center(
                                                        child: Text("ADD",
                                                          maxLines: 1,
                                                          overflow:
                                                          TextOverflow.ellipsis,
                                                          style: TextStyle(
                                                            color: (state.homeResponse.data?.deal?.active == false || !canAddToCart)
                                                                ? AppColors.greyLight6
                                                                : AppColors.main,
                                                            fontSize: Fontsize.normal2,
                                                            fontFamily: 'Ubuntu',
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      if (state.homeResponse.data?.deal?.active == true && canAddToCart)
                                                      {
                                                        bloc.addToCart(AddToCartRequest(
                                                          item: ItemRequest(productId: state.homeResponse.data?.deal?.productId),
                                                        ),);
                                                      }
                                                    },
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      color: AppColors.greyLight,
                                      height: 10,
                                    ),
                                  ],
                                )),

                            const SizedBox(
                              height: 0,
                            ),

                            // Lowest Price
                            Visibility(
                                visible:
                                    state.homeResponse.data?.cheapestProducts !=
                                        null,
                                child: Column(
                                  children: [
                                    CheapestProductLayout(
                                        title: Constants
                                            .lowestPrice,
                                        cheapestProduct: state.homeResponse.data
                                            ?.cheapestProducts,
                                        onClick1: () {
                                          if ((state.homeResponse.data!.cheapestProducts?.length ?? 0) > 0) {
                                            CheapestProduct item = state.homeResponse.data!.cheapestProducts![0];
                                            goToCartegories(0,state,item1: item);
                                          }
                                        },
                                        onClick2: () {
                                          navigate("open_regular");
                                        },
                                      isHorizontal: true,
                                    ),
                                    Container(
                                      color: AppColors.greyLight,
                                      height: 10,
                                    )
                                  ],
                                )),

                            // Otp
                            Visibility(
                                visible:
                                    state.homeResponse.data?.cheapestHerbs !=
                                        null,
                                child: Column(
                                  children: [
                                    CheapestProductLayout(
                                        title: Constants.otp,
                                        // title: Constants.essentialHerbs,
                                        cheapestProduct: state
                                            .homeResponse.data?.cheapestHerbs,
                                        onClick1: () {

                                        },
                                        onClick2: () {
                                          navigate("open_herbs");
                                        },
                                      isHorizontal: true,
                                    ),
                                    Container(
                                      color: AppColors.greyLight,
                                      height: 10,
                                    )
                                  ],
                                )),
                            Image.asset("assets/images/homePoster2.png"),
                            Container(
                              color: AppColors.greyLight,
                              height: 10,
                            ),
                            Visibility(
                                visible:
                                state.homeResponse.data?.cheapestHerbs !=
                                    null,
                                child: Column(
                                  children: [
                                    CheapestProductLayout(
                                      title: Constants.flashDeals,
                                      // title: Constants.essentialHerbs,
                                      cheapestProduct: state
                                          .homeResponse.data?.cheapestHerbs,
                                      onClick1: () {

                                      },
                                      onClick2: () {
                                        navigate("open_herbs");
                                      },
                                      isHorizontal: true,
                                    ),
                                    Container(
                                      color: AppColors.greyLight,
                                      height: 10,
                                    )
                                  ],
                                )),
                            Visibility(
                                visible:
                                state.homeResponse.data?.cheapestHerbs !=
                                    null,
                                child: Column(
                                  children: [
                                    CheapestProductLayout(
                                      title: Constants.buyAgain,
                                      // title: Constants.essentialHerbs,
                                      cheapestProduct: state
                                          .homeResponse.data?.cheapestHerbs,
                                      onClick1: () {

                                      },
                                      onClick2: () {
                                        navigate("open_herbs");
                                      },
                                      isHorizontal: true,
                                    ),
                                    Container(
                                      color: AppColors.greyLight,
                                      height: 10,
                                    )
                                  ],
                                )),
                          Container(
                            padding: const EdgeInsets.only(bottom: 5),
                            color: AppColors.greyLight,
                            height: 30,
                            alignment: Alignment.center,
                            child: const Text(Constants.recipeOfTheDay,style: TextStyle(
                                fontSize: Fontsize.heading1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w500)),
                          ),
                            const SizedBox(height: 245,child: VideoPlayerScreen(videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4")),
                            /*InkWell(
                                  child: Image.asset(
                                    'assets/images/ic_refer_and_earn_banner.png',
                                    width: double.infinity,
                                  ),
                                  onTap: (){
                                    navigate("open_refer");
                                  },
                                )
                                Container(
                                  color: AppColors.greyLight,
                                  height: 10,
                                ),*/

                            //Explore by categories section
                            // Explore by categories
                            // Padding(
                            //   padding: EdgeInsets.all(10),
                            //   child: Row(
                            //     children: [
                            //       Container(
                            //         child: const Expanded(
                            //           child: Text(
                            //             Constants.explorebyCategories,
                            //             style: TextStyle(
                            //                 fontSize: Fontsize.normal1,
                            //                 fontFamily: 'Ubuntu',
                            //                 fontWeight: FontWeight.w500),
                            //           ),
                            //         ),
                            //       ),
                            //       InkWell(
                            //         child: Row(
                            //           children: [
                            //             const Text(
                            //               Constants.seeAll,
                            //               style: TextStyle(
                            //                   color: AppColors.main,
                            //                   fontSize: Fontsize.normal1,
                            //                   fontFamily: 'Ubuntu',
                            //                   fontWeight: FontWeight.w500),
                            //             ),
                            //             const SizedBox(
                            //               width: 5,
                            //             ),
                            //             Center(
                            //               child: Image.asset(
                            //                 'assets/images/ic_viewmore_forward.png',
                            //                 width: 10,
                            //                 height: 10,
                            //                 color: AppColors.main,
                            //               ),
                            //             )
                            //           ],
                            //         ),
                            //         onTap: () {
                            //           if ((state.homeResponse.data!
                            //                       .productCategories?.length ??
                            //                   0) >
                            //               0) {
                            //             ProductCategories item = state
                            //                 .homeResponse
                            //                 .data!
                            //                 .productCategories![0];
                            //             goToCartegories(0,state,item: item);
                            //           }
                            //         },
                            //       )
                            //     ],
                            //   ),
                            // ),
                            // GridView.builder(
                            //   shrinkWrap: true,
                            //   physics: NeverScrollableScrollPhysics(),
                            //   gridDelegate:
                            //       SliverGridDelegateWithFixedCrossAxisCount(
                            //           crossAxisCount: 3,
                            //           childAspectRatio:
                            //               (MediaQuery.of(context)
                            //                           .size
                            //                           .height <
                            //                       800
                            //                   ? MediaQuery.of(context)
                            //                           .size
                            //                           .height *
                            //                       .0008
                            //                   : MediaQuery.of(context)
                            //                           .size
                            //                           .height *
                            //                       0.00085)
                            //           // mainAxisSpacing: 8.0,
                            //           // crossAxisSpacing: 8.0,
                            //
                            //           ),
                            //   itemCount: state
                            //       .homeResponse.data!.productCategories!.length,
                            //   itemBuilder: (context, index) {
                            //     ProductCategories item = state.homeResponse
                            //         .data!.productCategories![index]!;
                            //     return GestureDetector(
                            //       onTap: () async {
                            //         MixpanelController()
                            //             .category_clicked(item.title ?? "");
                            //         goToCartegories(index,state,item: item);
                            //       },
                            //       child: Center(
                            //         child: Wrap(
                            //           children: [
                            //             /*Image.network(
                            //                   item.image!,
                            //                   width: double.infinity, height: double.infinity,),*/
                            //             Padding(
                            //               padding: const EdgeInsets.all(10),
                            //               child: CachedNetworkImage(
                            //                 imageUrl: item.image ?? "",
                            //                 width: MediaQuery.of(context)
                            //                         .size
                            //                         .width *
                            //                     0.28,
                            //                 height: MediaQuery.of(context)
                            //                         .size
                            //                         .height *
                            //                     0.10,
                            //                 placeholder: (context, url) =>
                            //                     const Center(
                            //                   child: CircularProgressIndicator(
                            //                     color: AppColors.main,
                            //                   ),
                            //                 ),
                            //                 errorWidget:
                            //                     (context, url, error) =>
                            //                         Image.asset(
                            //                   'assets/images/place_holder.png',
                            //                   width: 30,
                            //                   height: 30,
                            //                   fit: BoxFit.fill,
                            //                 ),
                            //               ),
                            //             ),
                            //             Text(
                            //               item.message!,
                            //               textAlign: TextAlign.center,
                            //               maxLines: 2,
                            //               style: const TextStyle(
                            //                   color: AppColors.sonic_silver,
                            //                   fontSize: Fontsize.normal1_1,
                            //                   fontFamily: 'Ubuntu',
                            //                   fontWeight: FontWeight.w400),
                            //             )
                            //           ],
                            //         ),
                            //       ),
                            //     );
                            //   },
                            // ),

                            const SizedBox(
                              height: 30,
                            ),

                            /* Visibility(
                              visible: !membershipActive,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    child: const Text(
                                      Constants.whatOurCustomersSay,
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          fontSize: Fontsize.heading1,
                                          fontFamily: 'Ubuntu',
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  if(state.homeResponse.data!.testimony != null) ...[
                                  ExpandablePageView.builder(
                                    controller: testimonyPageController,
                                    onPageChanged: (index) {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                        setState(() {
                                          testimonyPage = index;
                                        });
                                      });
                                    },
                                    itemCount: state.homeResponse.data
                                            ?.testimony?.length ??
                                        0,
                                    itemBuilder: (context, index) {
                                      var item = state
                                          .homeResponse.data?.testimony?[index];
                                      return InkWell(
                                        child: Container(
                                          margin: const EdgeInsets.all(10),
                                          decoration: const BoxDecoration(
                                              color: AppColors.greyLight,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(20))),
                                          child: CachedNetworkImage(
                                            imageUrl: item?.image ?? "",
                                            //fit: BoxFit.cover,
                                            placeholder: (context, url) =>
                                                const Center(
                                              child: CircularProgressIndicator(
                                                color: AppColors.main,
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Icon(Icons.error),
                                          ),
                                        ),
                                        onTap: () {},
                                      );
                                    },
                                  ),]
                                  //SizedBox(height: 240,)
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 30,
                            ),*/
                          ],
                        ),
                      ),
                    ],
                  );
                }
                return Container();
              }),
            ),
          ),
        ),
      ),
    );
  }

  // Helper function to calculate discount percentage
  String _calculateDiscountPercentage(double price, double marketPrice) {
    if (marketPrice <= 0 || price >= marketPrice) return "G0%";
    final discount = ((marketPrice - price) / marketPrice * 100).round();
    return "G$discount%";
  }

  getUserName(SuccessHome state) {
    if (state.homeResponse.data?.user?.testUser == true) {
      return "Test User";
    } else {
      return state.homeResponse.data?.user?.name ?? "";
    }
  }

  decideMessage() {
    if (buyingMembership == true) {
      return Constants.membershipPurchasedSuccefull;
    } else if (buyingVeg == true) {
      return Constants.orderPlacedSuccessfull;
    } else if (walletDeposit == true) {
      return Constants.paymentSuccessfull;
    }
  }

  List<Widget> bannerPageIndicator(int count) {
    List<Widget> indicators = [];
    for (int i = 0; i < count; i++) {
      indicators.add(Container(
        width: 8.0,
        height: 8.0,
        margin: EdgeInsets.symmetric(horizontal: 4.0),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: bannerPage == i ? AppColors.main : Colors.grey),
      ));
    }
    return indicators;
  }

  nameText(SuccessHome state) {
    // WidgetsBinding.instance.addPostFrameCallback((_) =>
    //     Navigator.pushNamed(context, Routes.addressScreen));
    var address = state.homeResponse.data?.user?.address?.address;
    print("ADDRESS ${address}");
    if (address != null) {
      return Text(
          address.length > 15 ? address.substring(0, 15) + '...' : address,
          style: const TextStyle(
              fontSize: Fontsize.normal1,
              fontFamily: 'Ubuntu',
              color: AppColors.grey,
              fontWeight: FontWeight.normal));
    } else {
      return const Text(Constants.addDeliveryAddress,
          style: TextStyle(
              fontSize: Fontsize.normal1,
              fontFamily: 'Ubuntu',
              color: AppColors.main,
              fontWeight: FontWeight.normal));
    }
  }

  Future<void> navigate(String action) async {
    switch (action) {
      case "open_membership":
        {
          final somethingChanged =
              await Navigator.of(context).pushNamed(Routes.membershipScreen);
          if (somethingChanged == true) {
            bloc.getHome();
          }
          break;
        }
      case "open_orders":
        {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            var somethingChanged =
                await Navigator.of(context).pushNamed(Routes.pastOrders);
            if (somethingChanged != null && somethingChanged == true) {
              bloc.getHome();
            }
          });
          break;
        }
      case "open_refer":
        {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) => Navigator.of(context).pushNamed(Routes.refer));
          break;
        }
      case "open_daily":
        {
          var selectedTabIndex = getProductIndex("daily", successHome);
          if (successHome != null) {
            WidgetsBinding.instance.addPostFrameCallback(
                (_) => Navigator.of(context).pushNamed(Routes.categoryScreen,
                    arguments: CategoryArguments(
                      selectedTabIndex,
                      "daily",
                      successHome?.homeResponse.data?.allowedDailyOrder,
                      successHome: successHome!,
                    )));
            break;
          }
          break;
        }
      case "open_herbs":
        {
          var selectedTabIndex = getProductIndex("herbs", successHome);
          if (successHome != null) {
            WidgetsBinding.instance.addPostFrameCallback(
                (_) => Navigator.of(context).pushNamed(Routes.categoryScreen,
                    arguments: CategoryArguments(
                      selectedTabIndex,
                      "Herbs",
                      successHome?.homeResponse.data?.allowedDailyOrder,
                      successHome: successHome!,
                    )));
            break;
          }
          break;
        }
      case "open_regular":
        {
          var selectedTabIndex = getProductIndex("regular", successHome);
          if (successHome != null) {
            WidgetsBinding.instance.addPostFrameCallback(
                (_) => Navigator.of(context).pushNamed(Routes.categoryScreen,
                    arguments: CategoryArguments(
                      selectedTabIndex,
                      "Regular",
                      successHome?.homeResponse.data?.allowedDailyOrder,
                      successHome: successHome!,
                    )));
            break;
          }
          break;
        }
      case "open_cart":
        {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            var somethingChanged =
                await Navigator.of(context).pushNamed(Routes.cartScreen);
            if (somethingChanged != null && somethingChanged == true) {
              bloc.getHome();
            }
          });
          break;
        }
      case "open_fruits":
        {
          var selectedTabIndex = getProductIndex("fruits", successHome);
          if (successHome != null) {
            WidgetsBinding.instance.addPostFrameCallback(
                (_) => Navigator.of(context).pushNamed(Routes.categoryScreen,
                    arguments: CategoryArguments(
                      selectedTabIndex,
                      "fruits",
                      successHome?.homeResponse.data?.allowedDailyOrder,
                      successHome: successHome!,
                    )));
            break;
          }
          break;
        }
    }
  }

  // membershipCard(SuccessHome state) {
  //   var item = state.homeResponse.data;
  //   var hex = item?.dailyBanner?.colorCode;
  //   String? cleanedHex = hex?.substring(1);
  //   if (cleanedHex != null) {
  //     var code = Color(int.parse('0xFF$cleanedHex'));
  //     code = code.withOpacity(.6);
  //     return InkWell(
  //       child: Container(
  //         margin: EdgeInsets.only(top: 5),
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.all(Radius.circular(10)),
  //           color: code,
  //         ),
  //         child: Container(
  //           padding: const EdgeInsets.all(10),
  //           //decoration: Common.getBoxDecoration(code, 10.0, code),
  //           child: Row(
  //             crossAxisAlignment: CrossAxisAlignment.center,
  //             children: [
  //               Image.asset(
  //                 'assets/images/ic_home_bucket.png',
  //                 width: 100,
  //               ),
  //               Expanded(
  //                   child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                     Text(
  //                       item?.dailyBanner?.text ?? "",
  //                       style: const TextStyle(
  //                           color: AppColors.white,
  //                           fontSize: Fontsize.normal1,
  //                           fontFamily: 'Ubuntu',
  //                           fontWeight: FontWeight.bold),
  //                     ),
  //                     const SizedBox(
  //                       height: 5,
  //                     ),
  //                     Text(
  //                       item?.dailyBanner?.subtext1 ?? "",
  //                       style: const TextStyle(
  //                           color: AppColors.white,
  //                           fontStyle: FontStyle.italic,
  //                           fontSize: Fontsize.normal2,
  //                           fontFamily: 'Ubuntu',
  //                           fontWeight: FontWeight.w500),
  //                     ),
  //                     /*const SizedBox(height: 5,),
  //                             Text(item?.dailyBanner?.subtext2 ?? "",
  //                               style: const TextStyle(
  //                                   color: AppColors.white,
  //                                   fontSize: Fontsize.normal2_1,
  //                                   fontFamily: 'Ubuntu',
  //                                   fontWeight: FontWeight.normal),
  //                             )*/
  //                   ])),
  //               SvgPicture.asset('assets/images/ic_forward.svg')
  //             ],
  //           ),
  //         ),
  //       ),
  //       onTap: () {
  //         navigate(item?.dailyBanner?.action ?? "");
  //       },
  //     );
  //   }
  // }

  stepsTemplate(String stepNumber, String title, String substring) {
    return Container(
      padding: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stepNumber,
                style: const TextStyle(
                    fontSize: Fontsize.normal,
                    color: AppColors.main,
                    fontFamily: 'Ubuntu',
                    fontWeight: FontWeight.normal),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontSize: Fontsize.normal,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    substring,
                    style: const TextStyle(
                        height: 1.6,
                        fontSize: Fontsize.normal1_1,
                        color: AppColors.grey,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.normal),
                  )
                ],
              ))
            ],
          )
        ],
      ),
    );
  }

  provideSteps(SuccessHome state) {
    var steps = state.homeResponse.data?.staticSteps;
    if (steps != null) {
      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: steps.length,
        itemBuilder: (context, index) {
          return stepsTemplate("STEP ${steps[index].step}",
              steps[index].title.toString(), steps[index].body.toString());
        },
      );
    } else {
      return Container();
    }
  }

  void startAutoScrollBanner(int totalScrollCount) {
    timer = Timer.periodic(Duration(seconds: 5), (_) {
      if (bannerPageController.hasClients) {
        if (bannerPage < totalScrollCount - 1) {
          bannerPage++;
        } else {
          bannerPage = 0;
        }

        bannerPageController.animateToPage(
          bannerPage,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Widget _buildMarquee() {
    if (_controller != null) {
      return AnimatedBuilder(
        animation: _controller!,
        builder: (context, child) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Transform.translate(
                  offset: Offset(-_controller!.value * 200, 0.0),
                  // Adjust the distance of movement
                  child: Text(
                    Constants.youAreQuarterlyPack,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: Fontsize.normal2,
                        fontFamily: 'Ubuntu',
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    return Container();
  }

  void startAutoScrollTestimony(int totalScrollCount) {
    timer = Timer.periodic(Duration(seconds: 5), (_) {
      if (testimonyPageController.hasClients) {
        if (testimonyPage < totalScrollCount - 1) {
          testimonyPage++;
        } else {
          testimonyPage = 0;
        }

        testimonyPageController.animateToPage(
          testimonyPage,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _timer?.cancel();
    _controller?.dispose();
    bannerPageController.dispose();
    testimonyPageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      AppUpdateHelper().fetchAndUseRemoteConfig(context, null);
    }

    if (state == AppLifecycleState.paused) {}
  }

  Future<void> checkForAnyPendingTransaction() async {
    /*var paymentId = await getIt<SharedPref>().getPendingPaymentId();
    displayOrderId = await getIt<SharedPref>().getDisplayOrderId();
    deliveryDate = await getIt<SharedPref>().getDeliveryDate();
    buyingMembership = await getIt<SharedPref>().getBuyingMembership();
    buyingVeg = await getIt<SharedPref>().getBuyingVeg();
    walletDeposit = await getIt<SharedPref>().getWalletDeposit();
    if(paymentId!=null){
      bloc.paymentStatus(paymentId);
    }*/
    var orderId = await getIt<SharedPref>().getOrderId();
    if (orderId != null || (orderId?.length ?? 0) > 0) {
      bloc.updatePaymentStatus(null, orderId!);
    }
  }

  openBottomSheet(
      PaymentStatusScreen layout, ValueChanged<bool> actionWhenComplete) {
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
    ).whenComplete(() {
      if (!buttonClicked) {
        actionWhenComplete(true);
      }
    });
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

  var countdown = "";
  Timer? _timer = null;
  String minMaxWeight = "";

  void startCountdownForMidnight(SuccessHome state) {
    int? timestamp = state.homeResponse.data?.deal?.expiry;
    bool? active = state.homeResponse.data?.deal?.active;
    if (active == true) {
      if (timestamp != null) {
        final now = DateTime.now();
        final expiry = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
        //final midnight = DateTime(expiry.year, expiry.month, expiry.day);
        if (expiry.millisecondsSinceEpoch > now.millisecondsSinceEpoch) {
          final durationUntilMidnight = expiry.difference(now);

          print("Timer started for midnight. Will trigger at $expiry");

          _timer = Timer.periodic(Duration(seconds: 1), (timer) {
            final remainingTime =
                durationUntilMidnight - Duration(seconds: timer.tick);
            String formattedHours =
                remainingTime.inHours.toString().padLeft(2, '0');
            String formattedMinutes = remainingTime.inMinutes
                .remainder(60)
                .toString()
                .padLeft(2, '0');
            String formattedSeconds = remainingTime.inSeconds
                .remainder(60)
                .toString()
                .padLeft(2, '0');

            setState(() {
              if (remainingTime.inHours == 0 &&
                  remainingTime.inMinutes == 0 &&
                  remainingTime.inSeconds == 0) {
                countdown = "ENDED";
                canAddToCart = false;
                _timer?.cancel();
              } else {
                countdown =
                    "ENDS IN $formattedHours:$formattedMinutes:$formattedSeconds";
                canAddToCart = true;
              }
            });
          });
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            setState(() {
              countdown = "ENDED";
              canAddToCart = false;
            });
          });
        }
      }
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          countdown = "ENDED";
          canAddToCart = false;
        });
      });
    }
  }

  checkBannerCondition(SuccessHome state) {
    if (((state.homeResponse.data?.onboardingBanner?.length ?? 0) > 0) &&
        (state.homeResponse.data?.dailyBanner?.state != 2)) {
      return true;
    } else {
      return false;
    }
  }

  void navigateToCart() {}

  getProductIndex(String productname, SuccessHome? state) {
    var length = state?.homeResponse.data?.productCategories?.length ?? 0;
    for (var i = 0; i < length; i++) {
      if (productname ==
          state?.homeResponse.data?.productCategories?[i].title
              ?.toLowerCase()) {
        return i;
      }
    }
    return 0;
  }

  Future<void> goToCartegories(
      int index, SuccessHome state,{ProductCategories? item,CheapestProduct? item1,}) async {
    final somethingChanged =
        await Navigator.of(context).pushNamed(Routes.categoryScreen,
            arguments: CategoryArguments(
              index,
              item?.title,
              state.homeResponse.data?.allowedDailyOrder,
              successHome: state,
            ));
    if (somethingChanged != null && somethingChanged == true) {
      bloc.getHome();
    }
  }

  String dealOfTheDayCondition(SuccessHome state) {
    // widget.products?.piece != null
    //     ? "${widget.products?.piece} pieces $minMaxWeight"
    //     : minMaxWeight,
    double minWeight = state.homeResponse.data?.deal!.minWeight ?? 0.0;
    double maxWeight = state.homeResponse.data?.deal!.maxWeight ?? 0.0;
    if (minWeight > 0) {
      minMaxWeight =
          "(${minWeight.toStringAsFixed(0)} - ${maxWeight.toStringAsFixed(0)} ${state.homeResponse.data?.deal!.maxWeightUnit})";
    } else {
      minMaxWeight =
          "${maxWeight.toStringAsFixed(0)} ${state.homeResponse.data?.deal!.maxWeightUnit}";
    }
    if (state.homeResponse.data?.deal?.minWeight == 0) {
      return state.homeResponse.data?.deal?.piece != null
          ? "${state.homeResponse.data?.deal?.piece} pieces $minMaxWeight"
          : "${state.homeResponse.data?.deal?.maxWeight} ${state.homeResponse.data?.deal?.maxWeightUnit}";
    } else {
      return state.homeResponse.data?.deal?.piece != null
          ? "${state.homeResponse.data?.deal?.piece} pieces $minMaxWeight"
          : "${state.homeResponse.data?.deal?.minWeight} ${state.homeResponse.data?.deal?.minWeightUnit} - ${state.homeResponse.data?.deal?.maxWeight} ${state.homeResponse.data?.deal?.maxWeightUnit}";
    }
  }
}

class LifecycleEventHandler extends WidgetsBindingObserver {
  final AsyncCallback resumeCallBack;
  final AsyncCallback detachedCallBack;

  //AsyncCallback suspendingCallBack;

  LifecycleEventHandler(
      {required this.resumeCallBack, required this.detachedCallBack
      //required this.suspendingCallBack,
      });

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.resumed:
        if (resumeCallBack != null) {
          await resumeCallBack();
        }
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        await detachedCallBack();
        break;
      case AppLifecycleState.hidden: // New case added
        print('App is hidden');
        break;
    }
  }
}
