part of 'address_cubit.dart';

abstract class AddressState {}

class InitialBuildingList extends AddressState {}

class LoadingBuildingList extends AddressState {}
class SuccessBuildingList extends AddressState {
  final BuildingsResponse buildingsResponse;
  SuccessBuildingList(this.buildingsResponse);
}
class SuccessAreasList extends AddressState {
  final GetAreasResponse getAreasResponse;
  SuccessAreasList(this.getAreasResponse);
}
class ErrorBuildingList extends AddressState {}
class ErrorAreaList extends AddressState {}


class ErrorCreateAddress extends AddressState {}
class SuccessCreateAddress extends AddressState {
  final AddressResponse addressResponse;
  SuccessCreateAddress(this.addressResponse);
}


class ErrorAddressStateHome extends AddressState {}
class SuccessAddressStateHome extends AddressState {
  final HomeResponse homeResponse;
  SuccessAddressStateHome(this.homeResponse);
}

class ErrorBuyMembership extends AddressState {}
class SuccessBuyMembership extends AddressState {
  final BuyMembershipResponse buyMembershipResponse;
  SuccessBuyMembership({required this.buyMembershipResponse});
}

