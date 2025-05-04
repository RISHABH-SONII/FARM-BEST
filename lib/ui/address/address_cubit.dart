import 'dart:developer';

import 'package:bakulfresh/model/buildings/address_request.dart';
import 'package:bakulfresh/model/buildings/address_response.dart';
import 'package:bakulfresh/model/buildings/buildings_response.dart';
import 'package:bakulfresh/model/get_areas_response/get_areas_response.dart';
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/repository/IAddressRepository.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/ui/home/home_state.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../model/packages/buy_membership_response.dart';
import '../../utils/common.dart';

part 'address_state.dart';

class AddressCubit extends Cubit<AddressState> {
  AddressCubit(
      {required this.addressRepository, required this.productsRepository})
      : super(LoadingBuildingList());

  final IAddressRepository addressRepository;
  final IProductsRepository productsRepository;

  emitInitialState() {
    emit(InitialBuildingList());
  }

  buyMembership(String name, String uuid, String amount, bool walletPayment,
      String? promoCode) async {
    Common.showLoader();
    try {
      final data = await productsRepository.buyMembership(
          uuid, walletPayment, promoCode);
      Common.hideLoader();
      if (data != null) {
        MixpanelController().membership_payment(
            data.data?.status.toString() ?? "", amount, name);
        emit(SuccessBuyMembership(buyMembershipResponse: data));
      } else {
        emit(ErrorBuyMembership());
      }
    } catch (e) {
      print(e);
      emit(ErrorBuyMembership());
    }
  }

  getBuildingList(String? search) async {
    Common.showLoader();
    try {
      final data = await addressRepository.listBuilding(search);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessBuildingList(data));
      } else {
        emit(ErrorBuildingList());
      }
    } catch (e) {
      print(e);
      emit(ErrorBuildingList());
    }
  }

  getAreasList() async {
    Common.showLoader();
    try {
      final data = await addressRepository.areasList();
      Common.hideLoader();
      if (data != null) {
        emit(SuccessAreasList(data));
      } else {
        emit(ErrorAreaList());
      }
    } catch (e) {
      print(e);
      emit(ErrorAreaList());
    }
  }

  createAddress(
      String buildingId,
      String block,
      String? flatNumber,
      String name,
      double lat,
      double long,
      String address,
      String landmark,
      String addressType,) async {
    Common.showLoader();
    AddressRequest addressRequest =
        AddressRequest(
            lat: lat,
            lng: long,
            name: name,
            type: addressType);
    if (addressType == "FLAT") {
      addressRequest = AddressRequest(
        lat: lat,
        lng: long,
      type: addressType,
        address: address,
        landmark: landmark,
        building_name: buildingId,
        flatNumber: flatNumber,
        block: block,
        name: name,);
    }else{
    addressRequest = AddressRequest(
          lat: lat,
          lng: long,
          landmark: landmark,
          name: name,
          address: address,
          type: addressType);
    }
    log("ADDRESS REQUEST ${addressRequest.toJson()}");
    try {
      final data = await addressRepository.createAddress(addressRequest);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessCreateAddress(data));
      } else {
        emit(ErrorCreateAddress());
      }
    } catch (e) {
      print("EXCEPTION ${e}");
      emit(ErrorCreateAddress());
    }
  }

  getHome() async {
    Common.showLoader();
    try {
      final homeData = await addressRepository.getHome();
      Common.hideLoader();
      if (homeData != null) {
        emit(SuccessAddressStateHome(homeData));
      } else {
        emit(ErrorAddressStateHome());
      }
    } catch (e) {
      print(e);
      emit(ErrorAddressStateHome());
    }
  }
}
