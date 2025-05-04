
import 'package:bakulfresh/model/buildings/address_request.dart';
import 'package:bakulfresh/model/buildings/address_response.dart';
import 'package:bakulfresh/model/buildings/buildings_response.dart';
import 'package:bakulfresh/model/get_areas_response/get_areas_response.dart';
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/model/login/verifyOtp_response.dart';
import 'package:bakulfresh/model/login/register_response.dart';
import 'package:bakulfresh/utils/constants.dart';

import '../di/di_module.dart';
import '../network/rest_client.dart';
import '../utils/shared_pref.dart';

abstract class IAddressRepository {
  Future<BuildingsResponse?> listBuilding(String? search);
  Future<GetAreasResponse?> areasList();
  Future<AddressResponse?> createAddress(AddressRequest addressRequest);
  Future<HomeResponse?> getHome();
}

class AddressRepository extends IAddressRepository {
  final RestClient restClient;

  AddressRepository({required this.restClient});

  @override
  Future<BuildingsResponse?> listBuilding(String? search) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.listBuilding(bearerToken));
    if (response?.data != null) {
      BuildingsResponse x = BuildingsResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<GetAreasResponse?> areasList() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.areasList(bearerToken));
    if (response?.data != null) {
      GetAreasResponse x = GetAreasResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

  @override
  Future<AddressResponse?> createAddress(AddressRequest addressRequest) async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.createAddress(bearerToken, addressRequest));
    if (response?.data != null) {
      AddressResponse x = AddressResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }


  @override
  Future<HomeResponse?> getHome() async {
    String token = getIt<SharedPref>().verifyOtpResponse?.data.accessToken??"";
    String bearerToken = "${Constants.Bearer} $token";
    final response = await checkDioError(restClient.home(bearerToken));
    if (response?.data != null) {
      HomeResponse x = HomeResponse.fromJson(response!.data);
      return x;
    }
    return null;
  }

}