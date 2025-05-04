
import 'dart:async';


import 'package:bakulfresh/ui/home/home_screen.dart';
import 'package:bakulfresh/ui/login/app_update.dart';
import 'package:bakulfresh/ui/login/no_internet.dart';
// import 'package:connectivity/connectivity.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../di/di_module.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_update_helper.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../home/home_cubit.dart';
import '../menu/menu_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _MainScreen();
}

class _MainScreen extends State<MainScreen> {

  int _currentTabIndex = 0;
  // late Connectivity _connectivity;
  // late Stream<ConnectivityResult> _connectivityStream;
  bool _hasInternet = true;
  String url = "https://www.bf.com/minorijapaneserestaurant";
  int? customerSupportNumber;

  @override
  void initState()  {
    super.initState();
    checkInternetConnectivity();
    // internetListener();
    AppUpdateHelper().fetchAndUseRemoteConfig(context, true);
  }

  @override
  Widget build(BuildContext context) {

    return BlocProvider<HomeCubit>(
        create: (context) => getIt<HomeCubit>(),
        child: Scaffold(
          extendBody: false,
          backgroundColor: Colors.white,
          appBar: Common.getCommonAppBar(),
          body: _hasInternet ? _buildTabContent() : openBottomSheetLogin(context, NoInternet()),
            /*bottomNavigationBar: BottomNavigationBar(
              currentIndex: _currentTabIndex,
              onTap: _onTabTapped,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppColors.main,
              unselectedItemColor: AppColors.grey,
              unselectedFontSize: Fontsize.normal1,
              selectedFontSize: Fontsize.normal1,
              selectedIconTheme: const IconThemeData(
                  color: AppColors.main),
              unselectedIconTheme: const IconThemeData(
                  color: AppColors.grey),
              selectedLabelStyle: const TextStyle(
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.normal,
              ),
              unselectedLabelStyle: const TextStyle(
                fontFamily: 'Ubuntu',
                fontStyle: FontStyle.normal,
              ),
              items: [
                _buildBottomNavigationBarItem(
                    assetImage: AssetImage(
                        'assets/icons/ic_nav_home.png'),
                    label: Constants.home
                ),
                _buildBottomNavigationBarItem(
                    assetImage: AssetImage(
                        'assets/icons/ic_nav_explore.png'),
                    label: Constants.orders
                ),
                _buildBottomNavigationBarItem(
                    assetImage: AssetImage(
                        'assets/icons/ic_nav_cart.png'),
                    label: Constants.cart
                ),
                _buildBottomNavigationBarItem(
                    assetImage: AssetImage(
                        'assets/icons/ic_nav_menu.png'),
                    label: Constants.menu
                )
              ],
            )*/
        )
    );
  }


  void _onTabTapped(int index) {
    setState(() {
      _currentTabIndex = index;
    });
  }

  Widget _buildTabContent() {
    switch (_currentTabIndex) {
      case 0:
        return HomeScreen();
      case 1:
        WidgetsBinding.instance
            .addPostFrameCallback((_) =>
            Navigator.of(context)
                .pushNamed(Routes.pastOrders));
        return HomeScreen();
      case 2:
        WidgetsBinding.instance
            .addPostFrameCallback((_) =>
            Navigator.of(context)
                .pushNamed(Routes.cartScreen));
        return HomeScreen(); //Center(child: Text('Cart'));
      case 3:
        return MenuScreen();
    }
    return Container();
  }


  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required AssetImage assetImage,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Container(
        padding:  const EdgeInsets.all(5.0), // Add padding to the top
        child: ImageIcon(assetImage),
      ),
      label: label,
    );
  }

  // late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  // internetListener(){
  //   _connectivity = Connectivity();
  //   _connectivitySubscription = _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
  //     setState(() {
  //       _hasInternet = result != ConnectivityResult.none;
  //     });
  //   });
  // }

  @override
  void dispose() {
    // _connectivitySubscription.cancel();
    super.dispose();
  }


  checkInternetConnectivity() async {
    setState(() {
      _hasInternet = true;
    });
    // var connectivityResult = await (Connectivity().checkConnectivity());
    // setState(() {
    //   if (connectivityResult == ConnectivityResult.none) {
    //     //Common.showToast("No internet connection");
    //     _hasInternet = false; // No internet connection
    //   } else {
    //     _hasInternet = true; // Internet connection is available
    //   }
    // });
  }

  openBottomSheetLogin(BuildContext context, layout) {
    WidgetsBinding.instance.addPostFrameCallback((_) =>
        Navigator.of(context).pushNamed(Routes.noInternet)
    );
  }

}

