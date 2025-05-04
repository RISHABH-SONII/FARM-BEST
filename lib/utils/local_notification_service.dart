
import 'dart:collection';
import 'dart:io';

import 'package:bakulfresh/utils/push_notification_constants.dart';
import 'package:bakulfresh/utils/routes.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:path_provider/path_provider.dart';

import 'nav_key.dart';
import 'package:http/http.dart' as http;


class LocalNotificationService {

  static String channelId = "high_importance_channel";
  static String channelTitle = "High Importance Notifications";
  static String channelDesc = "This channel is used for important notifications.";


  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static void initialize() {

    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: AndroidInitializationSettings("@drawable/ic_launcher"),
      iOS: DarwinInitializationSettings(),
    );

    AndroidNotificationChannel channelAndroid =
    AndroidNotificationChannel(
      channelId, // id
      channelTitle, // title
      description: channelDesc, // description
      importance: Importance.max,
    );
    _notificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channelAndroid);

    _notificationsPlugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();

    _notificationsPlugin.initialize(initializationSettings,
        onDidReceiveNotificationResponse: onDidReceiveChatNotificationResponse);

    FirebaseMessaging.instance.getToken().then((token){
      print("token: $token");
    });

    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if(message!=null) {
        LocalNotificationService.createanddisplaynotification(message);
      } else {
        print("message is null");
      }
    });

    FirebaseMessaging.onMessage.listen((message) {
      LocalNotificationService.createanddisplaynotification(message);
      },
    );

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      for(var i=0; i<message.data.entries.length; i++){
        var key = message.data.entries.elementAt(i).key;
        var value = message.data.entries.elementAt(i).value;
        if(key == "screen"){
          redirection(value);
          break;
        }
      }
    },);
  }

  static void onDidReceiveChatNotificationResponse(
      NotificationResponse notificationResponse) async {
    redirection(notificationResponse.payload);
  }

  static void redirection(String? screen){
    if (screen != null) {
      if (screen == PushNotificationConstants.homeScreen) {
        Navigator.of(NavKey.navKey.currentContext!)
            .pushNamed(Routes.homeScreen, arguments: 4);
      } else if(screen == PushNotificationConstants.referScreen){
        Navigator.of(NavKey.navKey.currentContext!)
            .pushNamed(Routes.refer);
      } else if(screen == PushNotificationConstants.cartScreen){
        Navigator.of(NavKey.navKey.currentContext!)
            .pushNamed(Routes.cartScreen);
      } else if(screen == PushNotificationConstants.myOrderScreen){
        Navigator.of(NavKey.navKey.currentContext!)
            .pushNamed(Routes.pastOrders);
      } else if(screen == PushNotificationConstants.dailyScreen){
        Navigator.of(NavKey.navKey.currentContext!)
            .pushNamed(Routes.homeScreen);
      }
    }
  }

  static Future<void> createanddisplaynotification(RemoteMessage message) async {
    try {
      final String filePath = await downloadAndSaveImage(message.data['image']);

      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      NotificationDetails notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          channelId, // id
          channelTitle, // title
          importance: Importance.max,
          priority: Priority.high,
          color: Color(0xFFF56815),
          icon: "@drawable/ic_launcher_round_notif",
          //largeIcon: DrawableResourceAndroidBitmap('ic_launcher_foreground'),
          styleInformation: BigPictureStyleInformation(
            FilePathAndroidBitmap(filePath), // Use the downloaded image path
            contentTitle: message.notification?.title,
            summaryText: message.notification?.body,
            htmlFormatContentTitle: true,
          ),
        ),
        iOS: DarwinNotificationDetails(),
      );

      await _notificationsPlugin.show(
        id,
        message.notification?.title,
        message.notification?.body,
        notificationDetails,
        payload: message.data['screen']
      );
    } on Exception catch (e) {
      print(e);
    }
  }

  static Future<String> downloadAndSaveImage(String imageUrl) async {
    final response = await http.get(Uri.parse(imageUrl));

    if (response.statusCode == 200) {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String filePath = '${appDir.path}/notification_image.png';

      final File imageFile = File(filePath);
      await imageFile.writeAsBytes(response.bodyBytes);

      return filePath;
    } else {
      throw Exception('Failed to download image');
    }
  }

}
