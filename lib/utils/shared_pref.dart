
import 'dart:convert';
import 'dart:ffi';

import 'package:bakulfresh/model/login/verifyOtp_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/home/home_response.dart';

class SharedPref{
  SharedPref();

  static const String session = "session";
  static const String membership = "membership";
  static const String user = "user";
  static const String referalCode = "referalCode";
  static const String customerSupportNumber = "customerSupportNumber";
  static const String helpMessageBuildingNotFound = "helpMessageBuildingNotFound";
  static const String addressChangeMessage = "addressChangeMessage";
  static const String paymentId = "paymentId";
  static const String displayOrderId = "displayOrderId";
  static const String deliveryDate = "deliveryDate";
  static const String buyingMembership = "buyingMembership";
  static const String buyingVeg = "buyingVeg";
  static const String walletDeposit = "walletDeposit";
  static const String customerSupportMessage = "customerSupportMessage";
  static const String categorySearch = "categorySearch";
  static const String myOrderId = "myOrderId";
  VerifyOtpResponse? _verifyOtpResponse;
  VerifyOtpResponse? get verifyOtpResponse => _verifyOtpResponse;

  saveSessionToken(VerifyOtpResponse value) async {
    _verifyOtpResponse = value;
    final instance = await SharedPreferences.getInstance();
    final jsons = json.encode(value.toJson());
    instance.setString(session, jsons);
  }

  Future<VerifyOtpResponse?> getSessionToken() async {
    final instance = await SharedPreferences.getInstance();
    final data = instance.getString(session);
    if (data != null) {
      final jsonData = json.decode(data);
      _verifyOtpResponse = VerifyOtpResponse.fromJson(jsonData);
      return _verifyOtpResponse;
    }
    return null;
  }

  Future<bool> clearData() async {
    final instance = await SharedPreferences.getInstance();
    return instance.clear();
  }

  saveMembership(Membership value) async {
    Map<String, dynamic> myObjectMap = value.toJson(value);
    String serializedObject = jsonEncode(myObjectMap);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(membership, serializedObject);
  }

  Future<Membership?> getMembership() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? serializedObject = prefs.getString(membership);
    if (serializedObject != null) {
      Map<String, dynamic> userMap = jsonDecode(serializedObject);
      return Membership.fromJson(userMap);
    }
    return null;
  }

  saveReferalCode(String code) async {
    final instance = await SharedPreferences.getInstance();
    instance.setString(referalCode, code);
  }

  Future<String?> getReferalCode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(referalCode);
  }

  saveOrderId(String? orderid) async {
    final instance = await SharedPreferences.getInstance();
    instance.setString(myOrderId, orderid??"");
  }

  Future<String?> getOrderId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(myOrderId);
  }

  removeOrderId() async {
    final instance = await SharedPreferences.getInstance();
    instance.remove(myOrderId);
  }

  saveCustomerSupportNumber(String number) async {
    final instance = await SharedPreferences.getInstance();
    instance.setString(customerSupportNumber, number);
  }

  Future<String?> getCustomerSupportNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(customerSupportNumber);
  }

  saveCustomerSupportMessage(String msg) async {
    final instance = await SharedPreferences.getInstance();
    instance.setString(customerSupportMessage, msg);
  }

  Future<String?> getCustomerSupportMessage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(customerSupportMessage);
  }

  saveHelpMessageBuildingNotFound(String msg) async {
    final instance = await SharedPreferences.getInstance();
    instance.setString(helpMessageBuildingNotFound, msg);
  }

  Future<String?> getHelpMessageBuildingNotFound() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(helpMessageBuildingNotFound);
  }

  saveAddressChangeMessage(String msg) async {
    final instance = await SharedPreferences.getInstance();
    instance.setString(addressChangeMessage, msg);
  }

  Future<String?> getAddressChangeMessage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(addressChangeMessage);
  }

  saveUser(User value) async {
    Map<String, dynamic> myObjectMap = value.toJson();
    String serializedObject = jsonEncode(myObjectMap);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(user, serializedObject);
  }

  Future<User?> getUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? serializedObject = prefs.getString(user);
    if (serializedObject != null) {
      Map<String, dynamic> userMap = jsonDecode(serializedObject);
      return User.fromJson(userMap);
    }
    return null;
  }

  /*savePendingPaymentData(String _paymentId,
      String _displayOrderId, bool _buyingMembership,
      bool _buyingVeg, bool _walletDeposit, String _deliveryDate) async {
    final instance = await SharedPreferences.getInstance();
    instance.setString(paymentId, _paymentId);
    instance.setString(displayOrderId, _displayOrderId);
    instance.setString(deliveryDate, _deliveryDate);
    instance.setBool(buyingMembership, _buyingMembership);
    instance.setBool(buyingVeg, _buyingVeg);
    instance.setBool(walletDeposit, _walletDeposit);
  }

  Future<String?> getPendingPaymentId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(paymentId);
  }

  Future<String?> getDisplayOrderId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(displayOrderId);
  }

  Future<String?> getDeliveryDate() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(deliveryDate);
  }

  Future<bool?> getBuyingMembership() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(buyingMembership);
  }

  Future<bool?> getBuyingVeg() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(buyingVeg);
  }

  Future<bool?> getWalletDeposit() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(walletDeposit);
  }*/

  saveCategoriesSearch(List<String> values) async {
    final instance = await SharedPreferences.getInstance();
    instance.setStringList(categorySearch, values);
  }

  Future<List<String>?> getCategoriesSearch() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(categorySearch);
  }

  /*removePendingPaymentData() async {
    final instance = await SharedPreferences.getInstance();
    instance.remove(paymentId);
    instance.remove(displayOrderId);
    instance.remove(deliveryDate);
    instance.remove(buyingMembership);
    instance.remove(buyingVeg);
    instance.remove(walletDeposit);
  }*/

}