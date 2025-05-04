import 'dart:io';

import 'package:bakulfresh/firebase_options.dart';
import 'package:bakulfresh/repository/IHomeRepository.dart';
import 'package:bakulfresh/ui/feedback/feedback_viewmodel.dart';
import 'package:bakulfresh/ui/landing/landing_screen.dart';
import 'package:bakulfresh/ui/splash/splash_screen.dart';
import 'package:bakulfresh/utils/app_bloc_observer.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/local_notification_service.dart';
import 'package:bakulfresh/utils/mixpanel_constants.dart';
import 'package:bakulfresh/utils/mixpanel_controller.dart';
import 'package:bakulfresh/utils/nav_key.dart';
import 'package:bakulfresh/utils/routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import 'di/di_module.dart';
import 'env/enviroment.dart';

void main() async  {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isIOS) {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform
    );
  } else {
    await Firebase.initializeApp();
  }

  if (kDebugMode) {
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);//disable false
  }else{
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
  }
  const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: Environment.staging,
  );
  Environment().initConfig(environment);
  setup();

  LocalNotificationService.initialize();

  // Bloc.observer = AppBlocObserver();
  // runApp(const MyApp());

  //BlocOverrides.runZoned(() => runApp(const MyApp()), blocObserver: AppBlocObserver());

  Future<void> requestNotificationPermissions() async {
    final PermissionStatus status = await Permission.notification.request();

    if (status == PermissionStatus.granted) {
      print('Notification permissions granted');
    } else {
      print('Notification permissions denied');
    }
  }

  await requestNotificationPermissions();
  Bloc.observer = AppBlocObserver();
  runApp(const MyApp());
 // BlocOverrides.runZoned(() => runApp(const MyApp()), blocObserver: AppBlocObserver());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<StatefulWidget> createState() => _MyApp();

  // This widget is the root of your application.
  /*@override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or simply save your changes to "hot reload" in a Flutter IDE).
        // Notice that the counter didn't reset back to zero; the application
        // is not restarted.
        primarySwatch: Colors.blue,
        toggleableActiveColor: AppColors.main
      ),
      routerConfig: AppRouterConfig().router
      //home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }*/
}

class _MyApp extends State<MyApp> with WidgetsBindingObserver{
  late Mixpanel mixpanel;

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    initializeMixPanel();
    super.initState();
  }

  initializeMixPanel() async {
    mixpanel = await MixpanelController.init(Common.getSessionID());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => FeedbackViewModel(homeRepository: getIt<IHomeRepository>()))
        ],
      child: GlobalLoaderOverlay(
        useDefaultLoading: false,
        overlayWidget: const Center(
          //child: Lottie.asset('assets/lottie/lf30_editor_u3eg2usa.json', height: 100),
        ),
        child: MaterialApp(
          theme: ThemeData(
            fontFamily: "Ubuntu",
          ),
          debugShowCheckedModeBanner:
          Environment().config.environmentName == Environment.staging,
          onGenerateRoute: Routes.generateRoute,
          initialRoute: Routes.splashScreen,
          navigatorKey: NavKey.navKey,
          onGenerateInitialRoutes: (String initialRoute) {
            return [
              MaterialPageRoute(
                settings: RouteSettings(name: initialRoute),
                builder: (BuildContext context) {
                  return handleDeepLink(initialRoute);
                },
              ),
            ];
          },
        ),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // onResume
      Map<String, dynamic> properties = {
        MixpanelAttributesConstants.session_id: Common.getSessionID(),
        MixpanelAttributesConstants.event_id: Common.getEventID(),
      };

      mixpanel.track(MixpanelEventConstants.session_begin,
          properties: properties);
    }

    if (state == AppLifecycleState.paused) {
      // onPause
      Map<String, dynamic> properties = {
        MixpanelAttributesConstants.session_id: Common.getSessionID(),
        MixpanelAttributesConstants.event_id: Common.getEventID(),
      };

      mixpanel.track(MixpanelEventConstants.session_complete,
          properties: properties);
    }
  }

  Widget handleDeepLink(String deepLink) {
    switch (deepLink) {
      case 'splashScreen':
        return SplashScreen();
      case 'landingScreen':
        return LandingScreen(referalCode: null);
      default:
        return SplashScreen();
    }
  }



}











// import 'dart:io';
//
// import 'package:bakulfresh/firebase_options.dart';
// import 'package:bakulfresh/repository/IHomeRepository.dart';
// import 'package:bakulfresh/ui/feedback/feedback_viewmodel.dart';
// import 'package:bakulfresh/ui/landing/landing_screen.dart';
// import 'package:bakulfresh/ui/splash/splash_screen.dart';
// import 'package:bakulfresh/utils/app_bloc_observer.dart';
// import 'package:bakulfresh/utils/app_colors.dart';
// import 'package:bakulfresh/utils/common.dart';
// import 'package:bakulfresh/utils/local_notification_service.dart';
// import 'package:bakulfresh/utils/mixpanel_constants.dart';
// import 'package:bakulfresh/utils/mixpanel_controller.dart';
// import 'package:bakulfresh/utils/nav_key.dart';
// import 'package:bakulfresh/utils/routes.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:loader_overlay/loader_overlay.dart';
// import 'package:mixpanel_flutter/mixpanel_flutter.dart';
// import 'package:firebase_remote_config/firebase_remote_config.dart';
// import 'package:package_info_plus/package_info_plus.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:provider/provider.dart';
//
// import 'di/di_module.dart';
// import 'env/enviroment.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   if (Platform.isIOS) {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//   } else {
//     await Firebase.initializeApp();
//   }
//
//   await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(!kDebugMode);
//
//   const String environment = String.fromEnvironment(
//     'ENVIRONMENT',
//     defaultValue: Environment.staging,
//   );
//   Environment().initConfig(environment);
//
//   setup();
//
//   LocalNotificationService.initialize();
//
//   Bloc.observer = AppBlocObserver();
//
//   await _requestNotificationPermissions();
//
//   runApp(const MyApp());
// }
//
// Future<void> _requestNotificationPermissions() async {
//   final PermissionStatus status = await Permission.notification.request();
//   if (status == PermissionStatus.granted) {
//     print('Notification permissions granted');
//   } else {
//     print('Notification permissions denied');
//   }
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<StatefulWidget> createState() => _MyApp();
// }
//
// class _MyApp extends State<MyApp> with WidgetsBindingObserver {
//   late Mixpanel mixpanel;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     initializeMixPanel();
//   }
//
//   Future<void> initializeMixPanel() async {
//     mixpanel = await MixpanelController.init(Common.getSessionID());
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
//
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(
//           create: (context) => FeedbackViewModel(
//             homeRepository: getIt<IHomeRepository>(),
//           ),
//         ),
//       ],
//       child: GlobalLoaderOverlay(
//         useDefaultLoading: false,
//         overlayWidget: const Center(
//           // Custom loading animation can be added here
//           // child: Lottie.asset('assets/lottie/lf30_editor_u3eg2usa.json', height: 100),
//         ),
//         child: MaterialApp(
//           theme: ThemeData(
//             fontFamily: "Ubuntu",
//           ),
//           debugShowCheckedModeBanner: Environment().config.environmentName == Environment.staging,
//           onGenerateRoute: Routes.generateRoute,
//           initialRoute: Routes.splashScreen,
//           navigatorKey: NavKey.navKey,
//           onGenerateInitialRoutes: (String initialRoute) {
//             return [
//               MaterialPageRoute(
//                 settings: RouteSettings(name: initialRoute),
//                 builder: (BuildContext context) {
//                   return handleDeepLink(initialRoute);
//                 },
//               ),
//             ];
//           },
//         ),
//       ),
//     );
//   }
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     Map<String, dynamic> properties = {
//       MixpanelAttributesConstants.session_id: Common.getSessionID(),
//       MixpanelAttributesConstants.event_id: Common.getEventID(),
//     };
//
//     if (state == AppLifecycleState.resumed) {
//       mixpanel.track(MixpanelEventConstants.session_begin, properties: properties);
//     } else if (state == AppLifecycleState.paused) {
//       mixpanel.track(MixpanelEventConstants.session_complete, properties: properties);
//     }
//   }
//
//   Widget handleDeepLink(String deepLink) {
//     switch (deepLink) {
//       case 'splashScreen':
//         return SplashScreen();
//       case 'landingScreen':
//         return LandingScreen(referalCode: null);
//       default:
//         return SplashScreen();
//     }
//   }
// }
