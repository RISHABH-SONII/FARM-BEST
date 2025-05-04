
import 'package:bakulfresh/utils/routes.dart';
import 'package:bakulfresh/utils/shared_pref.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../di/di_module.dart';
import '../ui/announcement/remote_popup_layout.dart';

class AppUpdateHelper{

  void fetchAndUseRemoteConfig(BuildContext context, bool? showOnlyOnStart) async {
    getAndroidVersion().then((value) async {
      var currentAndroidVersion = int.parse(value);
      try {
        FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
        await remoteConfig.setConfigSettings(RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: const Duration(hours: 0),
        ));
        RemoteConfigValue(null, ValueSource.valueStatic);
        bool updated = await remoteConfig.fetchAndActivate();
        //if (updated) {
        //print("it is updated");

        var addressChangeMessage = remoteConfig.getString("address_change_message");
        var customerSupportMessage = remoteConfig.getString("customer_support_message");
        var helpMessageBuildingNotFound = remoteConfig.getString("help_message_building_not_found");
        var androidMinimumVersion = remoteConfig.getInt("android_minimum_version");
        var customerSupportNumber = remoteConfig.getInt("customer_support_number");
        var announcement = remoteConfig.getString("announcement");
        var showPopupOnAppLaunch = remoteConfig.getBool("show_popup_on_app_launch");
        var popupImage = remoteConfig.getString("popup_image");
        var popupVideo = remoteConfig.getString("popup_video");
        var popupText = remoteConfig.getString("popup_text");
        var popupHeading = remoteConfig.getString("popup_heading");
        print("customerSupportNumber  ${customerSupportNumber}");
        print("customerSupportNumber  ${announcement}");

        getIt<SharedPref>().saveCustomerSupportNumber(customerSupportNumber.toString()??"-");
        getIt<SharedPref>().saveCustomerSupportMessage(customerSupportMessage.toString()??"-");
        getIt<SharedPref>().saveHelpMessageBuildingNotFound(helpMessageBuildingNotFound.toString()??"-");
        getIt<SharedPref>().saveAddressChangeMessage(addressChangeMessage.toString()??"-");

        if(androidMinimumVersion > currentAndroidVersion){
          WidgetsBinding.instance.addPostFrameCallback(
                  (_) => Navigator.of(context).pushNamed(Routes.homeScreen)); // appUpdate route
        } else if(announcement.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback(
                  (_) => Navigator.of(context).pushNamed(Routes.homeScreen, arguments: announcement)); // annoucement route
        } else if(showPopupOnAppLaunch) {
          if(showOnlyOnStart==true) {
            WidgetsBinding.instance.addPostFrameCallback((_) =>
                openBottomSheet(context,
                    RemotePopup(
                      heading: popupHeading,
                      image: popupImage,
                      video: popupVideo,
                      message: popupText,
                    ), (value) {
                      Navigator.pop(context);
                    }
                )
            );
          }
        }
        print('androidMinimumVersion: $androidMinimumVersion');
        print('currentAndroidVersion: $currentAndroidVersion');
        print('announcement: $announcement');

        //} else {
        //print("it is not updated");
        //}
      } catch (e) {
        print('Error fetching remote config: $e');
      }

    });
  }

  Future<String> getAndroidVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appName = packageInfo.appName;
    String packageName = packageInfo.packageName;
    String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;
    return buildNumber;
  }


  openBottomSheet(BuildContext context, RemotePopup layout, ValueChanged<bool> actionWhenComplete){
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


}