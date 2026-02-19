import 'package:get/get.dart';
import 'package:foodpandaclome/src/core/utils/app_routes.dart';
import 'package:foodpandaclome/src/modules/authentication/controller/auth_controller.dart';

class SplashController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();

  @override
  void onReady() {
    super.onReady();
    navigateToNextScreen();
  }

  Future<void> navigateToNextScreen() async {
    // Wait for 2 seconds for branding experience
    await Future.delayed(const Duration(seconds: 3));

    if (_authController.user.value != null) {
      Get.offAllNamed(AppRoutes.dashboard);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
