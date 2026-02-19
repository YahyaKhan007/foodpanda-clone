import 'package:foodpandaclome/src/modules/splash/controller/splash_controller.dart';
import 'package:get/get.dart';
import 'package:foodpandaclome/src/modules/authentication/controller/auth_controller.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/controller/home_screen_controller.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/controller/cart_controller.dart';

import 'package:foodpandaclome/src/modules/dashboard_module/dashboard/controller/dashboard_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController());

    Get.put(SplashController());
    // Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<CartController>(CartController(), permanent: true);
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
  }
}
