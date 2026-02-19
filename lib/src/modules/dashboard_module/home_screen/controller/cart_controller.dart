import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/models/food_item_model.dart';

class CartController extends GetxController {
  final RxList<FoodItem> cartItems = <FoodItem>[].obs;

  double get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price);

  @override
  void onInit() {
    super.onInit();
    _loadCart();
  }

  void addToCart(FoodItem item, {bool fromHome = false}) {
    // If adding from Home, check for duplicates
    if (fromHome) {
      final isAlreadyInCart = cartItems.any((element) => element.id == item.id);
      if (isAlreadyInCart) {
        Get.snackbar(
          "Already in Cart",
          "${item.name} is already in your bucket!",
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFFF9800), // Orange for warning
          colorText: Colors.white,
          borderRadius: 12,
          margin: const EdgeInsets.all(16),
          icon: const Icon(Icons.info_outline, color: Colors.white, size: 28),
          shouldIconPulse: true,
          barBlur: 20,
          overlayBlur: 0.2, // Subtle background blur
          duration: const Duration(seconds: 2),
        );
        return;
      }
    }

    cartItems.add(item);
    _saveCart();

    // Show success snackbar only if from Home
    if (fromHome) {
      Get.snackbar(
        "Added to Cart",
        "${item.name} has been added to your delicious connection!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFD70F64), // Foodpanda Pink
        colorText: Colors.white,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        icon: const Icon(
          Icons.check_circle_outline,
          color: Colors.white,
          size: 28,
        ),
        shouldIconPulse: true,
        barBlur: 20,
        overlayBlur: 0.2,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void removeFromCart(FoodItem item) {
    cartItems.remove(item);
    _saveCart();
  }

  void clearCart() {
    cartItems.clear();
    _saveCart();
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(
      cartItems.map((item) => item.toJson()).toList(),
    );
    await prefs.setString('cart_items', encodedData);
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString('cart_items');

    if (encodedData != null) {
      final List<dynamic> decodedData = jsonDecode(encodedData);
      cartItems.assignAll(
        decodedData.map((item) => FoodItem.fromJson(item)).toList(),
      );
    }
  }
}
