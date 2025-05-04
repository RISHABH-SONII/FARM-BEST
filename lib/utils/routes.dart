import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/model/packages/new_package_response.dart';
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/ui/announcement/announcement_layout.dart';
import 'package:bakulfresh/ui/cart/cart_screen.dart';
import 'package:bakulfresh/ui/home/home_state.dart';
import 'package:bakulfresh/ui/login/app_update.dart';
import 'package:bakulfresh/ui/login/no_internet.dart';
import 'package:bakulfresh/ui/main/main_screen.dart';
import 'package:bakulfresh/ui/payment/PaymentPage.dart';
import 'package:bakulfresh/ui/paymentStatus/payment_status_screen.dart';
import 'package:bakulfresh/ui/placeOrder/place_order_screen.dart';
import 'package:bakulfresh/ui/profile/profile_screen.dart';
import 'package:bakulfresh/ui/rewards/rewards_screen.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../ui/address/address_screen.dart';
import '../ui/category/category_screen.dart';
import '../ui/category/search/category_search_screen.dart';
import '../ui/helpAndSupport/help_screen.dart';
import '../ui/home/home_screen.dart';
import '../ui/membership/membership_screen.dart';
import '../ui/membershipHistory/membership_history_screen.dart';
import '../ui/menu/menu_screen.dart';
import '../ui/pastOrders/my_orders_screen.dart';
import '../ui/refer/refer_screen.dart';
import '../ui/splash/splash_screen.dart';
import '../ui/landing/landing_screen.dart';
import '../ui/termsAndCondition/terms_conditions.dart';
import '../ui/wallet/wallet_screen.dart';
import 'mixpanel_controller.dart';

class Routes {
  static const String splashScreen = '/';
  static const String landingScreen = 'landing';
  static const String homeScreen = 'home';
  static const String categoryScreen = 'category';
  static const String cartScreen = 'cart';
  static const String membershipScreen = 'membership';
  static const String placeOrderScreen = 'placeOrder';
  static const String addressScreen = 'address';
  static const String mainScreen = 'main';
  static const String menuScreen = 'menu';
  static const String profileScreen = 'profile';
  static const String pastOrders = 'pastOrders';
  static const String announcement = 'announcement';
  static const String wallet = 'wallet';
  //static const String paymentStatus = 'paymentStatus';
  static const String refer = 'refer';
  static const String noInternet = 'noInternet';
  static const String appUpdate = 'appUpdate';
  static const String helpScreen = 'helpScreen';
  static const String termsAndCondition = 'TermsAndCondition';
  static const String paymentPage = 'PaymentPage';
  static const String membershipHistoryScreen = 'MembershipHistoryScreen';
  static const String categorySearch = 'searchCategory';
  static const String rewards = 'rewards';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashScreen:
        return MaterialPageRoute(
          builder: (context) => SplashScreen(),
        );
      case landingScreen:
        final String referalCode = settings.arguments.toString();
        return MaterialPageRoute(
          builder: (context) => LandingScreen(referalCode: referalCode,),
        );
      case homeScreen:
        return MaterialPageRoute(
          builder: (context) => HomeScreen(),
        );
      case categoryScreen:
        final args = settings.arguments as CategoryArguments;
        final selectedTabIndex = args.selectedTabIndex;
        final selectedTitle = args.selectedTitle;
        final SuccessHome successHome = args.successHome;
        final HomeResponse homeResponse = successHome.homeResponse;
        final bool allowedDailyOrder = args.allowedDailyOrder == true;
        return MaterialPageRoute(
          builder: (context) => CategoryScreen(
            selectedTitle,
            homeResponse: homeResponse,
            selectedTabIndex: selectedTabIndex,
            allowedDailyOrder: allowedDailyOrder,
          ),
        );

      case cartScreen:
        return MaterialPageRoute(
          builder: (context) => CartScreen(),
        );
      case membershipScreen:
        return MaterialPageRoute(
          builder: (context) => MembershipScreen(),
        );
      case placeOrderScreen:
        final Plans? data = settings.arguments as Plans?;
        return MaterialPageRoute(
          builder: (context) => PlaceOrderScreen(
            packagesData: data,
          ),
        );
      case addressScreen:
        final AddressScreenArguments? address = settings.arguments as AddressScreenArguments?;
        final BothPackage? packagesData = address?.packagesData;
        final Coupon? coupon = address?.coupon;
        final String? couponAppliedOnPlanId = address?.couponAppliedOnPlanId;
        final Plans? selectedPlan = address?.selectedPlan;
        return MaterialPageRoute(
          builder: (context) => AddressScreen(packagesData: packagesData, coupon: coupon, couponAppliedOnPlanId: couponAppliedOnPlanId,selectedPlan: selectedPlan),
        );
      case mainScreen:
        return MaterialPageRoute(
          builder: (context) => MainScreen(),
        );
      case menuScreen:
        MixpanelController().menu_clicked();
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => MenuScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(-1.0, 0.0);
            const end = Offset.zero;
            final tween = Tween(begin: begin, end: end);
            final offsetAnimation = animation.drive(tween);

            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );;
          },
        );
        /*return MaterialPageRoute(
          builder: (context) => MenuScreen(),
        );*/
      case profileScreen:
        return MaterialPageRoute(
          builder: (context) => ProfileScreen(),
        );
      case pastOrders:
        return MaterialPageRoute(
          builder: (context) => PastOrdersScreen(),
        );
      case wallet:
        return MaterialPageRoute(
          builder: (context) => WalletScreen(),
        );
      /*case paymentStatus:
        final PaymentStatusArguments arguments = settings.arguments as PaymentStatusArguments;
        final status = arguments.status;
        final orderId = arguments.orderId;
        return MaterialPageRoute(
          builder: (context) => PaymentStatusScreen(status: status, orderId: orderId,),
        );*/
      case refer:
        return MaterialPageRoute(
          builder: (context) => ReferScreen(),
        );
      case noInternet:
        return MaterialPageRoute(
          builder: (context) => NoInternet(),
        );
      case appUpdate:
        return MaterialPageRoute(
          builder: (context) => AppUpdate(),  //change here use AppUpdate instead of HomeScreen,
        );
      case helpScreen:
        return MaterialPageRoute(
          builder: (context) => HelpScreen(),
        );
      case announcement:
        final message = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => AnnouncementLayout(message: message),
        );
      case termsAndCondition:
        final tncParams = settings.arguments as TermsAndConditionParams;
        final title = tncParams.title;
        return MaterialPageRoute(
          builder: (context) => TermsAndConditionLayout(title: title),
        );
      case membershipHistoryScreen:
        return MaterialPageRoute(
          builder: (context) => MembershipHistoryScreen(),
        );
      case rewards:
        return MaterialPageRoute(
          builder: (context) => RewardsScreen(),
        );
      case categorySearch:
        final args = settings.arguments as CategorySearchArguments;
        final membershipActive = args.membershipActive;
        final allowedDailyOrder = args.allowedDailyOrder;
        return MaterialPageRoute(
          builder: (context) => CategorySearchScreen(
            membershipActive: membershipActive,
            allowedDailyOrder: allowedDailyOrder
          ),
        );
      case paymentPage:
        final paymentParams = settings.arguments as PaymentParams;
        final url = paymentParams.url;
        final orderId = paymentParams.orderId;
        final paymentId = paymentParams.paymentId;
        final displayOrderId = paymentParams.displayOrderId;
        final buyingMembership = paymentParams.buyingMembership;
        final buyingVeg = paymentParams.buyingVeg;
        final walletDeposit = paymentParams.walletDeposit;
        final deliveryDate = paymentParams.deliveryDate;
        final razorpayOrderId = paymentParams.razorpayOrderId;
        return MaterialPageRoute(
          builder: (context) => PaymentPage(
              url: url,
              orderid: orderId,
              paymentId: paymentId,
              displayOrderId: displayOrderId,
              buyingMembership: buyingMembership,
              buyingVeg: buyingVeg,
              walletDeposit: walletDeposit,
              deliveryDate: deliveryDate,
              razorpayOrderId: razorpayOrderId,
          ),
        );
      default:
        return defaultScreen();
    }
  }

  static defaultScreen() {
    return MaterialPageRoute(builder: (contex) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.main),
          ),
        ),
      );
    });
  }
}
