import 'package:mixpanel_flutter/mixpanel_flutter.dart';

import '../env/enviroment.dart';
import '../model/home/home_response.dart';
import 'common.dart';
import 'mixpanel_constants.dart';

class MixpanelController {
  static Mixpanel? mixpanel;
  static String? sessionid;

  static Future<Mixpanel> init(String sessionID) async {
    mixpanel ??= await Mixpanel.init(Environment().config.mixPanelAppId,
        optOutTrackingDefault: false, trackAutomaticEvents: true);
    mixpanel?.setLoggingEnabled(true);
    sessionid = sessionID;
    return mixpanel!;
  }

  registerUser(User user){
    mixpanel?.identify(user.id??"");
    mixpanel?.getPeople().set(MixpanelAttributesConstants.user_name, user.name);
    mixpanel?.getPeople().set(MixpanelAttributesConstants.user_id, user.id);
  }

  getStarted() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.get_started,
        properties: properties);
  }

  referalCodeClick( String code) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.code: code,
    };
    mixpanel?.track(MixpanelEventConstants.referral_code_clicked,
        properties: properties);
  }

  tnc_opened() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.tnc_opened, properties: properties);
  }

  i_agree_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.i_agree_clicked,
        properties: properties);
  }

  get_otp( String mobile, String code) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.mobile: mobile,
      MixpanelAttributesConstants.code: code,
    };
    mixpanel?.track(MixpanelEventConstants.get_otp, properties: properties);
  }

  resend_otp( String attempt_count) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.attempt_count: attempt_count,
    };
    mixpanel?.track(MixpanelEventConstants.resend_otp, properties: properties);
  }

  verify_otp() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.verify_otp, properties: properties);
  }

  home_non_members( String membership, String user_info) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.membership: membership,
      MixpanelAttributesConstants.user_info: user_info,
    };
    mixpanel?.track(MixpanelEventConstants.home_non_members,
        properties: properties);
  }

  buy_membership(String name, String amount) {
    Map<String, String> entries = {};
    entries['name'] = name;
    entries['price'] = amount;
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.package_details: entries,
    };
    mixpanel?.track(MixpanelEventConstants.buy_membership,
        properties: properties);
  }

  getPackageDetails(String name, String amount){
    Map<String, String> entries = {};
    entries['name'] = name;
    entries['price'] = amount;
    return entries;
  }

  membership_payment( String payment_status, String amount, String name) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.payment_status: payment_status,
      MixpanelAttributesConstants.amount: amount,
      MixpanelAttributesConstants.package_details: getPackageDetails(name, amount),
    };
    mixpanel?.track(MixpanelEventConstants.membership_payment,
        properties: properties);
  }

  add_delivery_address(String packagename, String amount, String username,
      String buidling_address, String wing, String flat_no) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.package_details: getPackageDetails(packagename, amount),
      MixpanelAttributesConstants.name: username,
      MixpanelAttributesConstants.buidling_address: buidling_address,
      MixpanelAttributesConstants.wing: wing,
      MixpanelAttributesConstants.flat_no: flat_no,
    };
    mixpanel?.track(MixpanelEventConstants.add_delivery_address,
        properties: properties);
  }

  society_not_found( String packagename, String amount, String user_phone_number) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.package_details:  getPackageDetails(packagename, amount),
      MixpanelAttributesConstants.user_phone_number: user_phone_number,
    };
    mixpanel?.track(MixpanelEventConstants.society_not_found,
        properties: properties);
  }

  building_selected(String building_name) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.building_name: building_name,
    };
    mixpanel?.track(MixpanelEventConstants.building_selected,
        properties: properties);
  }

  home_members( String wallet_balance, String membership_expiry_date) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.wallet_balance: wallet_balance,
      MixpanelAttributesConstants.membership_expiry_date:
      Common.getTimeFromTimestamp(int.parse(membership_expiry_date)),
    };
    mixpanel?.track(MixpanelEventConstants.home_members,
        properties: properties);
  }

  daily_vegetable_banner_clicked( String action) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.action: action,
    };
    mixpanel?.track(MixpanelEventConstants.daily_vegetable_banner_clicked,
        properties: properties);
  }

  promotional_banner_clicked(String action) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.action: action,
    };
    mixpanel?.track(MixpanelEventConstants.promotional_banner_clicked,
        properties: properties);
  }

  category_clicked(String category_clicked) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.category_name: category_clicked,
    };
    mixpanel?.track(MixpanelEventConstants.category_clicked,
        properties: properties);
  }

  add_item( String product_name, String category, String price) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.product_name: product_name,
      MixpanelAttributesConstants.category: category,
      MixpanelAttributesConstants.price: price,
    };
    mixpanel?.track(MixpanelEventConstants.add_item, properties: properties);
  }

  go_to_cart( String cart_value, String cart_items_count, String checkout_from) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.cart_value: cart_value,
      MixpanelAttributesConstants.cart_items_count: cart_items_count,
      MixpanelAttributesConstants.checkout_from: checkout_from,
    };
    mixpanel?.track(MixpanelEventConstants.go_to_cart, properties: properties);
  }

  remove_item( String product_name, String category, String price) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.product_name: product_name,
      MixpanelAttributesConstants.category: category,
      MixpanelAttributesConstants.price: price,
    };
    mixpanel?.track(MixpanelEventConstants.remove_item, properties: properties);
  }

  remove_membership_from_cart(String membership_price, String expiry_date) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.membership_price: membership_price,
      MixpanelAttributesConstants.expiry_date: expiry_date,
    };
    mixpanel?.track(MixpanelEventConstants.remove_membership_from_cart,
        properties: properties);
  }

  membership_added_to_cart(String membership_price, String expiry_date) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.membership_price: membership_price,
      MixpanelAttributesConstants.expiry_date: expiry_date,
    };
    mixpanel?.track(MixpanelEventConstants.membership_added_to_cart,
        properties: properties);
  }

  place_order_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.place_order_clicked,
        properties: properties);
  }

  order_placed(
    String order_id,
    String total_amount,
    String wallet_paid,
  ) {
    Map<String, String> properties = {
      MixpanelAttributesConstants.session_id: sessionid.toString(),
      MixpanelAttributesConstants.order_id: order_id.toString(),
      MixpanelAttributesConstants.total_amount: total_amount,
      MixpanelAttributesConstants.wallet_paid: wallet_paid,
    };
    mixpanel?.track(MixpanelEventConstants.order_placed,
        properties: properties);
  }

  menu_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.menu_clicked,
        properties: properties);
  }

  help_support_clicked(
    String customer_care_number,
    String message,
  ) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.customer_care_number: customer_care_number,
      MixpanelAttributesConstants.message: message,
    };
    mixpanel?.track(MixpanelEventConstants.help_support_clicked,
        properties: properties);
  }

  my_orders_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.my_orders_clicked,
        properties: properties);
  }

  my_membership_history_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.my_membership_history_clicked,
        properties: properties);
  }

  order_need_help(
    String order_id,
    String option_selected,
  ) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.order_id: order_id,
      MixpanelAttributesConstants.option_selected: option_selected,
    };
    mixpanel?.track(MixpanelEventConstants.order_need_help,
        properties: properties);
  }

  wallet_clicked( String wallet_balance) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.wallet_balance: wallet_balance,
    };
    mixpanel?.track(MixpanelEventConstants.wallet_clicked,
        properties: properties);
  }

  product_added_from_recommendation( String product_name) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.product_name: product_name,
    };
    mixpanel?.track(MixpanelEventConstants.product_added_from_recommendation,
        properties: properties);
  }

  apply_coupon( String coupon_code, String cart_value) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.coupon_code: coupon_code,
      MixpanelAttributesConstants.cart_value: cart_value,
    };
    mixpanel?.track(MixpanelEventConstants.apply_coupon,
        properties: properties);
  }

  referral_click() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.referral_click,
        properties: properties);
  }

  referral_code_copy(String sessionid, String code) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.code: code,
    };
    mixpanel?.track(MixpanelEventConstants.referral_code_copy,
        properties: properties);
  }

  referral_code_share(String sessionid, String message) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.message: message,
    };
    mixpanel?.track(MixpanelEventConstants.referral_code_share,
        properties: properties);
  }

  my_profile_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.my_profile_clicked,
        properties: properties);
  }

  delivery_address_change_clicked(String message) {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
      MixpanelAttributesConstants.message: message,
    };
    mixpanel?.track(MixpanelEventConstants.delivery_address_change_clicked,
        properties: properties);
  }

  logout_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.logout_clicked,
        properties: properties);
  }

  delete_account_clicked() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.delete_account_clicked,
        properties: properties);
  }

  timeline_viewmore() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.timeline_viewmore,
        properties: properties);
  }

  timeline_speaker() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.timeline_speaker,
        properties: properties);
  }

  timeline_open_packages() {
    Map<String, dynamic> properties = {
      MixpanelAttributesConstants.session_id: sessionid,
    };
    mixpanel?.track(MixpanelEventConstants.timeline_open_packages,
        properties: properties);
  }

//session_id, order_id, option_selected
}
