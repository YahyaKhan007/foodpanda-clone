import 'package:get/get.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/models/food_item_model.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/repo/home_repo.dart';
import 'package:foodpandaclome/src/core/utils/app_routes.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/controller/cart_controller.dart';

class HomeController extends GetxController {
  final HomeRepository _homeRepository = HomeRepository();
  final RxList<FoodItem> foodItems = <FoodItem>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    foodItems.bindStream(_homeRepository.getFoodItems());
    ever(foodItems, (_) => isLoading.value = false);
  }

  void addToCart(FoodItem item) {
    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().addToCart(item, fromHome: true);
    } else {
      Get.snackbar('Error', 'Cart Controller not initialized');
    }
  }

  void goToCart() {
    Get.toNamed(AppRoutes.cart);
  }
}
