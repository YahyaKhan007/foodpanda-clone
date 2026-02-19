import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:foodpandaclome/src/core/utils/app_colors.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/controller/cart_controller.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/models/food_item_model.dart';

class ProductDetailSheet extends StatefulWidget {
  final FoodItem item;

  const ProductDetailSheet({super.key, required this.item});

  @override
  State<ProductDetailSheet> createState() => _ProductDetailSheetState();
}

class _ProductDetailSheetState extends State<ProductDetailSheet> {
  int quantity = 1;

  void _increment() {
    setState(() {
      quantity++;
    });
  }

  void _decrement() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 15, bottom: 10),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          // Hero Image
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: 250,
              width: double.infinity,
              child: CachedNetworkImage(
                imageUrl: widget.item.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[100],
                  child: const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        widget.item.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(20),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Color(0xFFDAA520),
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "4.5", // Static rating for now
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary.withAlpha(200),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  widget.item.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 30),

                // Price and Quantity Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${(widget.item.price * quantity).toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          _buildQtyBtn(Icons.remove, _decrement),
                          SizedBox(
                            width: 40,
                            child: Text(
                              quantity.toString(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          _buildQtyBtn(Icons.add, _increment),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // Add to Cart Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // Since existing logic adds one by one, we loop or update logic.
                      // For now, let's just loop to add 'quantity' times or ideally update logic to support qty.
                      // Given constraints (using existing addToCart), we can just loop or pass qty if supported.
                      // Since CartController.addToCart(item) adds one, we might need to call it multiple times
                      // or better: update CartController to accept quantity.
                      // For simplicity and safety with existing code, let's just add 'quantity' times
                      // BUT with a single snackbar.

                      // Actually, CartController logic:
                      // void addToCart(FoodItem item, {bool fromHome = false})

                      // Let's modify logic briefly to support bulk add or just call it loop?
                      // Looping is bad for snackbars if default is true.
                      // Luckily we control fromHome.

                      if (Get.isRegistered<CartController>()) {
                        final cartController = Get.find<CartController>();
                        for (int i = 0; i < quantity; i++) {
                          // Only show snackbar on the LAST one, or manually show it once.
                          // Actually addToCart logic has duplication check if fromHome=true.
                          // We should probably just add it directly to list if we want multiple quantity of same item?
                          // Wait, current logic: "if fromHome, check for duplicates".
                          // This implies we CANNOT have multiple of same item from home?
                          // Ah, checking `cartItems.any((element) => element.id == item.id)`
                          // This means the cart only holds UNIQUE items?
                          // If so, quantity 1 is max.
                          // Let's check CartController logic again.
                          /*
                            if (fromHome) {
                              final isAlreadyInCart = cartItems.any((element) => element.id == item.id);
                              if (isAlreadyInCart) { ... return; }
                            }
                            cartItems.add(item);
                           */
                          // Yes, fromHome blocks duplicates.
                          // So if user selects Qty 5 here, they can't add 5?
                          // Unless we bypass `fromHome=true` and manage it manually.

                          // Decision: We should bypass the `fromHome` check in the controller for this specific action
                          // OR update controller to handle quantity.
                          // Best approach: Add 'quantity' parameter to addToCart or just add repeatedly with fromHome=false.

                          cartController.addToCart(
                            widget.item,
                            fromHome: false,
                          );
                        }

                        // Show Manual Success Snackbar
                        Get.back(); // Close sheet
                        Get.snackbar(
                          "Added to Cart",
                          "${widget.item.name} (x$quantity) added to your delicious connection!",
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: const Color(0xFFD70F64),
                          colorText: Colors.white,
                          borderRadius: 12,
                          margin: const EdgeInsets.all(16),
                          icon: const Icon(
                            Icons.check_circle_outline,
                            color: Colors.white,
                            size: 28,
                          ),
                          duration: const Duration(seconds: 2),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 5,
                      shadowColor: AppColors.primary.withAlpha(100),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).padding.bottom + 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Icon(icon, size: 20, color: Colors.black87),
      ),
    );
  }
}
