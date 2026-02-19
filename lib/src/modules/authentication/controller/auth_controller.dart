import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:foodpandaclome/src/modules/authentication/repo/auth_repository.dart';
import 'package:foodpandaclome/src/core/utils/app_routes.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final Rx<User?> user = Rx<User?>(null);

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    user.bindStream(FirebaseAuth.instance.authStateChanges());
    // ever(user, _setInitialScreen);
  }

  // void _setInitialScreen(User? user) {
  //   if (user == null) {
  //     Get.offAllNamed(AppRoutes.login);
  //   } else {
  //     Get.offAllNamed(AppRoutes.dashboard);
  //   }
  // }

  void signInWithGoogle() async {
    try {
      isLoading.value = true;
      await _authRepository.signInWithGoogle();
      if (user.value != null) {
        Get.offAllNamed(AppRoutes.dashboard);
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Login failed: $e",
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void signOut() async {
    try {
      await _authRepository.signOut();
      Get.offAllNamed(AppRoutes.login);
    } catch (_) {
      // Handle error cleanly or ignore
    }
  }
}
