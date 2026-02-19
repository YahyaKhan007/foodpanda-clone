import 'package:get/get.dart';
import 'package:foodpandaclome/src/modules/authentication/views/sign_in.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/dashboard/views/dashboard.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/views/home_view.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/views/cart_screen.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/views/checkout_screen.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/views/success_screen.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/order_tracking/views/order_tracking_screen.dart';
import 'package:foodpandaclome/src/modules/splash/views/splash_view.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String home = '/home';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String success = '/success';
  static const String orderTracking = '/order_tracking';
}

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(name: AppRoutes.login, page: () => const SignInView()),
    GetPage(name: AppRoutes.dashboard, page: () => const DashboardView()),
    GetPage(name: AppRoutes.home, page: () => const HomeView()),
    GetPage(name: AppRoutes.cart, page: () => const CartScreen()),
    GetPage(name: AppRoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: AppRoutes.success, page: () => const SuccessScreen()),
    GetPage(
      name: AppRoutes.orderTracking,
      page: () => const OrderTrackingScreen(),
    ),
  ];
}
