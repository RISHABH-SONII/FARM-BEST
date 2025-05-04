import 'dart:developer';

import 'package:bakulfresh/model/buildings/buildings_response.dart';
import 'package:bakulfresh/model/packages/new_package_response.dart';
import 'package:bakulfresh/ui/address/address_cubit.dart';
import 'package:bakulfresh/ui/address/area_list_layout.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:bakulfresh/utils/generic_button_go_to_cart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

import '../../di/di_module.dart';
import '../../model/home/home_response.dart';
import '../../model/packages/packages_response.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../membership/membership_card.dart';
import '../membership/offerForYou/offer_for_you_card.dart';
import '../payment/PaymentPage.dart';
import '../paymentStatus/payment_status_screen.dart';
import 'buildings_list_layout.dart';

class AddressScreen extends StatefulWidget {
  final BothPackage? packagesData;
  final Coupon? coupon;
  final String? couponAppliedOnPlanId;
  Plans? selectedPlan;

  AddressScreen(
      {super.key,
      required this.packagesData,
      required this.coupon,
      required this.couponAppliedOnPlanId,
      this.selectedPlan});

  @override
  State<StatefulWidget> createState() => _AddressScreen();
}

class _AddressScreen extends State<AddressScreen> {
  var showBuildingList = false;
  var bloc = getIt<AddressCubit>();
  String? selectedBuildingUuid;
  String? selectedAreaId;
  final TextEditingController textControllerArea = TextEditingController();
  final TextEditingController _textControllerBuilding = TextEditingController();
  final TextEditingController _textControllerName = TextEditingController();
  final TextEditingController _textControllerHouseOrFlatNo =
      TextEditingController();
  final TextEditingController _textControllerWingOrBlock =
      TextEditingController();
  final TextEditingController _textControllerAddress = TextEditingController();
  final TextEditingController _textControllerLandmark = TextEditingController();
  FocusNode _textFocusNodeName = FocusNode();
  FocusNode _textFocusNodeHouseOrFlatNo = FocusNode();
  FocusNode _textFocusNodeWingOrBlock = FocusNode();
  bool isEnabled = false;
  bool once = true;
  double latitude = 0.0;
  double longitude = 0.0;
  bool addressAvailable = false;
  String selectedAddressType = "FLAT";

  @override
  void initState() {
    super.initState();
    getAddress().then((_address) {
      setState(() {
        if (_address?.flatNumber == null ||
            _address?.flatNumber?.isEmpty == true) {
          addressAvailable = false;
        } else {
          addressAvailable = true;
        }
      });
    });
    getLatLong();
    bloc.getBuildingList(null);
    bloc.getAreasList();
    once = true;
  }

  getLatLong() {
    handleLocationPermission(context);
    Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) async {
      setState(() {
        latitude = position.latitude;
        longitude = position.longitude;
        print("Latitude ${latitude} Longitude ${longitude}");
      });
    }).onError(
      (error, stackTrace) {
        print("${error}");
      },
    );
  }

  Future<bool> handleLocationPermission(context) async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {});
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {});
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      setState(() {});
      return false;
    }
    setState(() {});
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (!ModalRoute.of(context)!.isFirst) {
          Navigator.pop(context);
        }
        return false;
      },
      child: SafeArea(
          top: false,
          child: BlocProvider<AddressCubit>.value(
              value: getIt<AddressCubit>(),
              child: Scaffold(
                appBar: Common.getCommonAppBar(),
                body: BlocBuilder<AddressCubit, AddressState>(
                    builder: (context, state) {
                  if (state is InitialBuildingList) {
                  } else if (state is SuccessCreateAddress) {
                    bloc.getHome();
                  } else if (state is SuccessAddressStateHome) {
                    bloc.emitInitialState();
                    getIt<SharedPref>()
                        .saveUser(state.homeResponse.data?.user ?? User());
                    getIt<SharedPref>().saveMembership(
                        state.homeResponse.data?.membership ?? Membership());
                    if (once) {
                      once = false;
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        Navigator.pushNamedAndRemoveUntil(
                            context, Routes.mainScreen, (route) => false);
                      });

                      // processPlaceOrderMembership(widget.selectedPlan);
                    }
                  } else if (state is ErrorCreateAddress) {
                    Common.showToast(Constants.somethingWentWrongPlease);
                  } else if (state is SuccessBuyMembership) {
                    bloc.emitInitialState();
                    if (state.buyMembershipResponse.data?.status == "paid" &&
                        state.buyMembershipResponse.data?.paymentUrl?.isEmpty ==
                            true) {
                      var id = state.buyMembershipResponse.data?.displayOrderId;
                      WidgetsBinding.instance.addPostFrameCallback(
                          (_) => openBottomSheet(PaymentStatusScreen(
                              status: Constants.membershipPurchasedSuccefull,
                              orderId: id ?? "",
                              okGotIt: (value) {
                                WidgetsBinding.instance.addPostFrameCallback(
                                    (_) => Navigator.pushNamedAndRemoveUntil(
                                        context,
                                        Routes.mainScreen,
                                        (route) => false));
                              })));
                    } else {
                      WidgetsBinding.instance.addPostFrameCallback((_) =>
                          Navigator.of(context).pushNamed(Routes.paymentPage,
                              arguments: PaymentParams(
                                url: state.buyMembershipResponse.data
                                        ?.paymentUrl ??
                                    "",
                                orderId:
                                    state.buyMembershipResponse.data?.orderId ??
                                        "",
                                paymentId: state.buyMembershipResponse.data
                                        ?.paymentId ??
                                    "",
                                displayOrderId: state.buyMembershipResponse.data
                                        ?.displayOrderId ??
                                    "",
                                buyingMembership: true,
                                buyingVeg: false,
                                walletDeposit: false,
                                deliveryDate: state.buyMembershipResponse.data
                                        ?.deliveryDate ??
                                    "",
                                razorpayOrderId: state.buyMembershipResponse
                                        .data?.razorpayOrderId ??
                                    "",
                              )));
                    }
                  }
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
                              if (!ModalRoute.of(context)!.isFirst) {
                                Navigator.pop(context);
                              }
                            },
                          ),
                          SizedBox(width: 20),
                          const Text(Constants.setDeliveryAddress,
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
                                  padding: EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Visibility(
                                          visible: widget.packagesData != null,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                  Constants.chooseYourPlanAs,
                                                  textAlign: TextAlign.left,
                                                  style: TextStyle(
                                                      fontSize:
                                                          Fontsize.normal1,
                                                      fontFamily: 'Ubuntu',
                                                      fontWeight:
                                                          FontWeight.normal)),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              const Text(Constants.planSelected,
                                                  style: TextStyle(
                                                      fontSize:
                                                          Fontsize.normal1_1,
                                                      fontFamily: 'Ubuntu',
                                                      fontWeight:
                                                          FontWeight.normal)),
                                              SizedBox(
                                                height: 5,
                                              ),
                                              OfferForYouCard(
                                                borderColor: Colors.black,
                                                upperViewColor:
                                                    AppColors.mainLight2,
                                                packagesData: widget
                                                    .packagesData?.monthly,
                                                showPrice: false,
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              const Text(Constants.frequency,
                                                  style: TextStyle(
                                                      fontSize:
                                                          Fontsize.normal1_1,
                                                      fontFamily: 'Ubuntu',
                                                      fontWeight:
                                                          FontWeight.normal)),
                                              SizedBox(
                                                height: 5,
                                              ),
                                              OfferForYouCard(
                                                borderColor: Colors.black,
                                                upperViewColor:
                                                    AppColors.F1FFE3,
                                                packagesData:
                                                    widget.selectedPlan,
                                                showPrice: true,
                                                showDescription: false,
                                              ),
                                              Container(
                                                padding: EdgeInsets.all(5),
                                                child: Text(
                                                    widget.selectedPlan?.id ==
                                                            widget.packagesData
                                                                ?.quarterly.id
                                                        ? widget
                                                                .packagesData
                                                                ?.quarterly
                                                                .warning ??
                                                            ""
                                                        : widget
                                                                .packagesData
                                                                ?.monthly
                                                                .warning ??
                                                            "",
                                                    textAlign: TextAlign.left,
                                                    style: TextStyle(
                                                        color: widget.selectedPlan?.id ==
                                                                widget
                                                                    .packagesData
                                                                    ?.quarterly
                                                                    .id
                                                            ? AppColors.greenLight4
                                                            : AppColors.F51515,
                                                        fontSize: Fontsize.normal2,
                                                        fontFamily: 'Ubuntu',
                                                        fontWeight: FontWeight.normal)),
                                              ),
                                              Center(
                                                child: Visibility(
                                                    visible: widget
                                                            .selectedPlan?.id !=
                                                        widget.packagesData
                                                            ?.quarterly.id,
                                                    child: InkWell(
                                                      child: const Text(
                                                          "Click to upgrade",
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                              decoration:
                                                                  TextDecoration
                                                                      .underline,
                                                              decorationColor:
                                                                  AppColors
                                                                      .F51515,
                                                              color: AppColors
                                                                  .F51515,
                                                              fontSize: Fontsize
                                                                  .normal2,
                                                              fontFamily:
                                                                  'Ubuntu',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                      onTap: () {
                                                        setState(() {
                                                          widget.selectedPlan =
                                                              widget
                                                                  .packagesData
                                                                  ?.quarterly;
                                                        });
                                                      },
                                                    )),
                                              )
                                            ],
                                          )
                                          /*MembershipCard(
                                                  borderColor: AppColors.main,
                                                  upperViewColor: AppColors.mainLight2,
                                                  packagesData: widget.packagesData,
                                                  applyOrRemoveOption: false,
                                                  onRemoved: (packageCouponApplyRequest){
                                                    //onRemove(packageCouponApplyRequest);
                                                  },
                                                  coupon: widget.coupon,
                                                  onApply: (packageCouponApplyRequest){

                                                  },
                                                  couponAppliedOnPlanId: widget.couponAppliedOnPlanId
                                              )*/
                                          ),
                                      const SizedBox(height: 10),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(Constants.setDeliveryLocation,
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                      FontWeight.normal)),
                                          Common.outlinedTextField(
                                            context,
                                            Constants.name,
                                            TextField(
                                              controller: _textControllerName,
                                              focusNode: _textFocusNodeName,
                                              textAlign: TextAlign.start,
                                              cursorColor: Colors.grey,
                                              onChanged: setButtonStatus(),
                                              style: TextStyle(
                                                fontSize: Fontsize.normal1_1,
                                              ),
                                              decoration: const InputDecoration(
                                                labelStyle: TextStyle(
                                                  color: Colors.grey,
                                                ),
                                                border: OutlineInputBorder(),
                                                focusedBorder:
                                                    OutlineInputBorder(),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 20,
                                          ),
                                          Text("Select your Hose Type"),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  selectedAddressType = "FLAT";
                                                  selectedBuildingUuid = null;
                                                  selectedAreaId = null;
                                                  textControllerArea.clear();
                                                  _textControllerLandmark
                                                      .clear();
                                                  _textControllerAddress
                                                      .clear();
                                                  _textControllerBuilding
                                                      .clear();
                                                  _textControllerHouseOrFlatNo
                                                      .clear();
                                                  _textControllerWingOrBlock
                                                      .clear();
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 10,
                                                      horizontal: 40),
                                                  decoration: BoxDecoration(
                                                      color:
                                                          selectedAddressType ==
                                                                  "FLAT"
                                                              ? AppColors.main
                                                                  .withOpacity(
                                                                      .6)
                                                              : AppColors
                                                                  .greyLight2,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12)),
                                                  child: Center(
                                                      child: Text(
                                                    "FLAT",
                                                    style: TextStyle(
                                                        color: AppColors.white),
                                                  )),
                                                ),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  selectedAddressType = "HOUSE";
                                                  selectedBuildingUuid = null;
                                                  selectedAreaId = null;
                                                  textControllerArea.clear();
                                                  _textControllerLandmark
                                                      .clear();
                                                  _textControllerAddress
                                                      .clear();
                                                  _textControllerBuilding
                                                      .clear();
                                                  _textControllerHouseOrFlatNo
                                                      .clear();
                                                  _textControllerWingOrBlock
                                                      .clear();
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 10,
                                                      horizontal: 40),
                                                  decoration: BoxDecoration(
                                                      color:
                                                          selectedAddressType ==
                                                                  "HOUSE"
                                                              ? AppColors.main
                                                                  .withOpacity(
                                                                      .6)
                                                              : AppColors
                                                                  .greyLight2,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12)),
                                                  child: Center(
                                                      child: Text(
                                                    "HOUSE",
                                                    style: TextStyle(
                                                        color: AppColors.white),
                                                  )),
                                                ),
                                              ),
                                            ],
                                          ),
                                          /*   GestureDetector(
                                            child: Theme(
                                              data: ThemeData(
                                                disabledColor: Colors.black,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 1, right: 1),
                                                child: Common.outlinedTextField(
                                                  context,
                                                  Constants.area,
                                                  TextField(
                                                    controller:
                                                        textControllerArea,
                                                    enabled: false,
                                                    textAlign: TextAlign.start,
                                                    cursorColor: Colors.grey,
                                                    onChanged:
                                                        setButtonStatus(),
                                                    style: TextStyle(
                                                        color: AppColors.black,
                                                        fontSize:
                                                            Fontsize.normal1_1,
                                                        fontWeight:
                                                            FontWeight.w400),
                                                    decoration: InputDecoration(
                                                      labelStyle: TextStyle(
                                                          fontSize:
                                                              Fontsize.normal1,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w400),
                                                      border: OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color: AppColors
                                                                  .black)),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .black)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            onTap: () async {
                                              User? user =
                                                  await getIt<SharedPref>()
                                                      .getUser();
                                              Common.closeKeyboard();
                                              openBottomSheetAreas(
                                                  context,
                                                  AreaListLayout(
                                                      addressState: state,
                                                      areaData: (data) {
                                                        textControllerArea
                                                                .text =
                                                            data.name ?? "";
                                                        selectedAreaId =
                                                            data.id;
                                                      },
                                                      packagesData: widget
                                                          .packagesData
                                                          ?.monthly,
                                                      phoneNumber:
                                                          user?.mobileNumber ??
                                                              ""));
                                            },
                                          ),*/
                                          selectedAddressType == "FLAT"
                                              ? Column(
                                                  children: [
                                                    GestureDetector(
                                                      child: Theme(
                                                        data: ThemeData(
                                                          disabledColor:
                                                              Colors.black,
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 1,
                                                                  right: 1),
                                                          child: Common
                                                              .outlinedTextField(
                                                            context,
                                                            Constants.building,
                                                            TextField(
                                                              controller:
                                                                  _textControllerBuilding,
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              cursorColor:
                                                                  Colors.grey,
                                                              onChanged:
                                                                  setButtonStatus(),
                                                              style: TextStyle(
                                                                  color:
                                                                      AppColors
                                                                          .black,
                                                                  fontSize: Fontsize
                                                                      .normal1_1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                              decoration:
                                                                  const InputDecoration(
                                                                hintText:
                                                                    "Enter ${Constants.building}",
                                                                labelStyle: TextStyle(
                                                                    color: AppColors
                                                                        .black,
                                                                    fontSize:
                                                                        Fontsize
                                                                            .normal1_1,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400),
                                                                border: OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                            color:
                                                                                AppColors.black)),
                                                                focusedBorder:
                                                                    OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      /*     onTap: () async {
                                                        User? user = await getIt<
                                                                SharedPref>()
                                                            .getUser();
                                                        Common.closeKeyboard();
                                                        openBottomSheetBuilding(
                                                            context,
                                                            BuildingListLayout(
                                                                addressState:
                                                                    state,
                                                                buildingData:
                                                                    (data) {
                                                                  _textControllerBuilding
                                                                          .text =
                                                                      data.name ??
                                                                          "";
                                                                  selectedBuildingUuid =
                                                                      data.id;
                                                                  print(
                                                                      "BUILDING DATA ${data.toJson()}");
                                                                },
                                                                selectedArea:
                                                                    selectedAreaId,
                                                                packagesData: widget
                                                                    .packagesData
                                                                    ?.monthly,
                                                                phoneNumber:
                                                                    user?.mobileNumber ??
                                                                        ""));
                                                      },*/
                                                    ),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: Common
                                                              .outlinedTextField(
                                                            context,
                                                            Constants
                                                                .houseFlatNo,
                                                            TextField(
                                                              controller:
                                                                  _textControllerHouseOrFlatNo,
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              cursorColor:
                                                                  Colors.grey,
                                                              onChanged:
                                                                  setButtonStatus(),
                                                              style: TextStyle(
                                                                  color:
                                                                      AppColors
                                                                          .black,
                                                                  fontSize: Fontsize
                                                                      .normal1_1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                              decoration:
                                                                  const InputDecoration(
                                                                hintText:
                                                                    "Enter ${Constants.houseFlatNo}",
                                                                labelStyle: TextStyle(
                                                                    color: AppColors
                                                                        .black,
                                                                    fontSize:
                                                                        Fontsize
                                                                            .normal1_1,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400),
                                                                border:
                                                                    OutlineInputBorder(),
                                                                focusedBorder:
                                                                    OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Common
                                                              .outlinedTextField(
                                                            context,
                                                            Constants.wingBlock,
                                                            TextField(
                                                              controller:
                                                                  _textControllerWingOrBlock,
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              cursorColor:
                                                                  Colors.grey,
                                                              onChanged:
                                                                  setButtonStatus(),
                                                              style: TextStyle(
                                                                  color:
                                                                      AppColors
                                                                          .black,
                                                                  fontSize: Fontsize
                                                                      .normal1_1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                              decoration:
                                                                  const InputDecoration(
                                                                hintText:
                                                                    "Enter ${Constants.wingBlock}",
                                                                labelStyle: TextStyle(
                                                                    color: AppColors
                                                                        .black,
                                                                    fontSize:
                                                                        Fontsize
                                                                            .normal1_1,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400),
                                                                border:
                                                                    OutlineInputBorder(),
                                                                focusedBorder:
                                                                    OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      child: Theme(
                                                        data: ThemeData(
                                                          disabledColor:
                                                              Colors.black,
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 1,
                                                                  right: 1),
                                                          child: Common
                                                              .outlinedTextField(
                                                            context,
                                                            Constants.landmark,
                                                            TextField(
                                                              controller:
                                                                  _textControllerLandmark,
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              cursorColor:
                                                                  Colors.grey,
                                                              onChanged:
                                                                  setButtonStatus(),
                                                              style: TextStyle(
                                                                  color:
                                                                      AppColors
                                                                          .black,
                                                                  fontSize: Fontsize
                                                                      .normal1_1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                              decoration:
                                                                  const InputDecoration(
                                                                hintText:
                                                                    "Enter ${Constants.landmark}",
                                                                labelStyle: TextStyle(
                                                                    color: AppColors
                                                                        .black,
                                                                    fontSize:
                                                                        Fontsize
                                                                            .normal1_1,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400),
                                                                border: OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                            color:
                                                                                AppColors.black)),
                                                                focusedBorder:
                                                                    OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      /*     onTap: () async {
                                                        User? user = await getIt<
                                                                SharedPref>()
                                                            .getUser();
                                                        Common.closeKeyboard();
                                                        openBottomSheetBuilding(
                                                            context,
                                                            BuildingListLayout(
                                                                addressState:
                                                                    state,
                                                                buildingData:
                                                                    (data) {
                                                                  _textControllerBuilding
                                                                          .text =
                                                                      data.name ??
                                                                          "";
                                                                  selectedBuildingUuid =
                                                                      data.id;
                                                                  print(
                                                                      "BUILDING DATA ${data.toJson()}");
                                                                },
                                                                selectedArea:
                                                                    selectedAreaId,
                                                                packagesData: widget
                                                                    .packagesData
                                                                    ?.monthly,
                                                                phoneNumber:
                                                                    user?.mobileNumber ??
                                                                        ""));
                                                      },*/
                                                    ),
                                                  ],
                                                )
                                              : Column(
                                                  children: [
                                                    Common.outlinedTextField(
                                                      context,
                                                      Constants.address,
                                                      TextField(
                                                        controller:
                                                            _textControllerAddress,
                                                        textAlign:
                                                            TextAlign.start,
                                                        cursorColor:
                                                            Colors.grey,
                                                        onChanged:
                                                            setButtonStatus(),
                                                        style: TextStyle(
                                                            color:
                                                                AppColors.black,
                                                            fontSize: Fontsize
                                                                .normal1_1,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400),
                                                        decoration:
                                                            const InputDecoration(
                                                          hintText:
                                                              "Enter ${Constants.address}",
                                                          labelStyle: TextStyle(
                                                              color: AppColors
                                                                  .black,
                                                              fontSize: Fontsize
                                                                  .normal1_1,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                          border:
                                                              OutlineInputBorder(),
                                                          focusedBorder:
                                                              OutlineInputBorder(),
                                                        ),
                                                      ),
                                                    ),
                                                    Common.outlinedTextField(
                                                      context,
                                                      Constants.landmark,
                                                      TextField(
                                                        controller:
                                                            _textControllerLandmark,
                                                        textAlign:
                                                            TextAlign.start,
                                                        cursorColor:
                                                            Colors.grey,
                                                        onChanged:
                                                            setButtonStatus(),
                                                        style: TextStyle(
                                                            color:
                                                                AppColors.black,
                                                            fontSize: Fontsize
                                                                .normal1_1,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400),
                                                        decoration:
                                                            const InputDecoration(
                                                          hintText:
                                                              "Enter ${Constants.landmark}",
                                                          labelStyle: TextStyle(
                                                              color: AppColors
                                                                  .black,
                                                              fontSize: Fontsize
                                                                  .normal1_1,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                          border:
                                                              OutlineInputBorder(),
                                                          focusedBorder:
                                                              OutlineInputBorder(),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                        ],
                                      )
                                      // Visibility(
                                      //     visible: !addressAvailable,
                                      //     child: ),
                                    ],
                                  )),
                            ],
                          ),
                        )),
                        GestureDetector(
                          onTap: () {
                            runAfterDelay();
                          },
                          child: Container(
                            width: double.infinity,
                            margin: EdgeInsets.symmetric(
                                vertical: 15, horizontal: 15),
                            padding: EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(
                                color: isEnabled
                                    ? AppColors.main.withOpacity(.6)
                                    : AppColors.greyLight6,
                                borderRadius: BorderRadius.circular(25)),
                            child: Center(
                              child: Text(
                                Constants.setDeliveryAddress,
                                style: TextStyle(
                                    color: AppColors.ghostWhite,
                                    fontFamily: 'Ubuntu',
                                    fontSize: Fontsize.normal,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        )
                        /*     Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: Column(
                              children: [
                                const SizedBox(height: 10),

                                const SizedBox(height: 10),
                              ],
                            )),*/
                      ],
                    ),
                  );
                }),
              ))),
    );
  }

  void runAfterDelay() {
    if (addressAvailable) {
      // processPlaceOrderMembership(widget.selectedPlan);
      Navigator.pushNamedAndRemoveUntil(
          context, Routes.mainScreen, (route) => false);
    } else {
      createAddress();
    }
  }

  void createAddress() {
/*    if (selectedAddressType == "FLAT" && selectedBuildingUuid == null) {
      Common.showToast("Please select a society to proceed");
      return;
    }
    if (selectedAddressType == "FLAT" &&
        _textControllerWingOrBlock.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (selectedAddressType == "FLAT" &&
        _textControllerHouseOrFlatNo.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (selectedAddressType == "FLAT" && selectedBuildingUuid == null) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (selectedAreaId == null) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (selectedAddressType == "HOUSE" && _textControllerAddress.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (selectedAddressType == "HOUSE" &&
        _textControllerLandmark.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (_textControllerName.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }*/
    // if (selectedAddressType == "FLAT" && _textControllerBuilding.text.isEmpty) {
    //   Common.showToast("Please select a society to proceed");
    //   return;
    // }
    if (selectedAddressType == "FLAT" &&
        _textControllerHouseOrFlatNo.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (selectedAddressType == "FLAT" &&
        _textControllerWingOrBlock.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (selectedAddressType == "FLAT" && _textControllerBuilding.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    // if (selectedAreaId == null) {
    //   Common.showToast("Please fill all fields to proceed");
    //   return;
    // }
    if (selectedAddressType == "HOUSE" && _textControllerAddress.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (_textControllerLandmark.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }
    if (_textControllerName.text.isEmpty) {
      Common.showToast("Please fill all fields to proceed");
      return;
    }

    bloc.createAddress(
        _textControllerBuilding.text,
        _textControllerWingOrBlock.text,
        _textControllerHouseOrFlatNo.text,
        _textControllerName.text,
        latitude,
        longitude,
        _textControllerAddress.text,
        _textControllerLandmark.text,
        selectedAddressType);
    MixpanelController().add_delivery_address(
        widget.packagesData?.monthly?.title ?? "",
        widget.packagesData?.monthly?.toString() ?? "",
        _textControllerName.text,
        textControllerArea.text,
        _textControllerWingOrBlock.text,
        _textControllerHouseOrFlatNo.text);
  }

  @override
  void dispose() {
    super.dispose();
    _textControllerName.dispose();
    _textControllerHouseOrFlatNo.dispose();
    _textControllerWingOrBlock.dispose();
    textControllerArea.dispose();
  }

  openBottomSheetBuilding(BuildContext context, BuildingListLayout layout) {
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
      // if (_textControllerName.text.isEmpty) {
      //   focus(_textFocusNodeName);
      // } else if (_textControllerHouseOrFlatNo.text.isEmpty) {
      //   focus(_textFocusNodeHouseOrFlatNo);
      // } else if (_textControllerWingOrBlock.text.isEmpty) {
      //   focus(_textFocusNodeWingOrBlock);
      // }
    });
  }

  openBottomSheetAreas(BuildContext context, AreaListLayout layout) {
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
      // if (_textControllerName.text.isEmpty) {
      //   focus(_textFocusNodeName);
      // } else if (_textControllerHouseOrFlatNo.text.isEmpty) {
      //   focus(_textFocusNodeHouseOrFlatNo);
      // } else if (_textControllerWingOrBlock.text.isEmpty) {
      //   focus(_textFocusNodeWingOrBlock);
      // }
    });
  }

  focus(FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

  setButtonStatus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        if (_textControllerName.text.isEmpty) {
          isEnabled = false;
        } else if (selectedAddressType == "FLAT" &&
            _textControllerHouseOrFlatNo.text.isEmpty) {
          isEnabled = false;
        } else if (selectedAddressType == "FLAT" &&
            _textControllerWingOrBlock.text.isEmpty) {
          isEnabled = false;
        } else if (selectedAddressType == "FLAT" &&
            _textControllerBuilding.text.isEmpty) {
          isEnabled = false;
        } else if (selectedAddressType == "HOUSE" &&
            (_textControllerAddress.text.isEmpty)) {
          isEnabled = false;
        } else if (_textControllerLandmark.text.isEmpty) {
          isEnabled = false;
        } else {
          isEnabled = true;
        }
      });
    });
  }

  static getUser() async {
    User? user = await getIt<SharedPref>().getUser();
    return user;
  }

  User? user;
  Address? address;
  Future<Address?> getAddress() async {
    user = await getUser();
    address = user?.address;
    return address;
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
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          Navigator.pushNamedAndRemoveUntil(
              context, Routes.mainScreen, (route) => false));
    });
  }
}

class AddressScreenArguments {
  final BothPackage? packagesData;
  final Coupon? coupon;
  final String? couponAppliedOnPlanId;
  final Plans? selectedPlan;
  AddressScreenArguments(
      {required this.packagesData,
      required this.coupon,
      required this.couponAppliedOnPlanId,
      required this.selectedPlan});
}
