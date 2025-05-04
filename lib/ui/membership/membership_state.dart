part of 'membership_cubit.dart';

abstract class MembershipState {}

class InitialState extends MembershipState {}
class LoadingMembership extends MembershipState {}
class SuccessMembership extends MembershipState {
  final PackagesResponse packagesResponse;
  SuccessMembership({required this.packagesResponse});
}
class ErrorMembership extends MembershipState {}


class SuccessBuyMembership extends MembershipState {
  final BuyMembershipResponse buyMembershipResponse;
  SuccessBuyMembership({required this.buyMembershipResponse});
}
class ErrorBuyMembership extends MembershipState {}


class SuccessMembershipApplyCoupon extends MembershipState {
  final PackageCouponApplyResponse packageCouponApplyResponse;
  SuccessMembershipApplyCoupon({required this.packageCouponApplyResponse});
}
class ErrorMembershipApplyCoupon extends MembershipState {}