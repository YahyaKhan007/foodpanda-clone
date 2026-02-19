import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:foodpandaclome/src/core/utils/app_colors.dart';
import 'package:foodpandaclome/src/modules/authentication/controller/auth_controller.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/controller/cart_controller.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/order_tracking/models/order_model.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/order_tracking/repo/order_repository.dart';
import 'package:foodpandaclome/src/core/utils/app_routes.dart';

class CheckoutScreen extends GetView<CartController> {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    final OrderRepository orderRepository = OrderRepository();
    const double deliveryFee = 2.50; // Fixed delivery fee for now

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Delivery Address'),
            _buildAddressCard(),
            const SizedBox(height: 20),
            _buildSectionTitle('Payment Method'),
            _buildPaymentMethodCard(),
            const SizedBox(height: 20),
            _buildSectionTitle('Order Summary'),
            _buildOrderItemsList(controller),
            const SizedBox(height: 20),
            _buildBillDetails(controller, deliveryFee),
            const SizedBox(height: 100), // Space for bottom button
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () async {
                await _handlePlaceOrder(
                  authController,
                  orderRepository,
                  deliveryFee,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Place Order',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(20),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildAddressCard() {
    return _buildCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.location_on_outlined, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Home',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  '123, Food Street, Flavor Town, NY 10001',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          Icon(Icons.edit_outlined, color: Colors.grey[400], size: 20),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodCard() {
    return _buildCard(
      child: Row(
        children: [
          const Icon(Icons.payments_outlined, color: AppColors.primary),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Cash on Delivery',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Icon(Icons.radio_button_checked, color: AppColors.primary),
        ],
      ),
    );
  }

  Widget _buildOrderItemsList(CartController controller) {
    return _buildCard(
      child: Obx(
        () => ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.cartItems.length,
          separatorBuilder: (context, index) => const Divider(),
          itemBuilder: (context, index) {
            final item = controller.cartItems[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      "${1}x  ${item.name}",
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '\$${item.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBillDetails(CartController controller, double deliveryFee) {
    return _buildCard(
      child: Obx(() {
        final subtotal = controller.totalPrice;
        final total = subtotal + deliveryFee;
        return Column(
          children: [
            _buildBillRow('Subtotal', subtotal),
            const SizedBox(height: 8),
            _buildBillRow('Delivery Fee', deliveryFee),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }

  Widget _buildBillRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 15)),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Future<void> _handlePlaceOrder(
    AuthController authController,
    OrderRepository orderRepository,
    double deliveryFee,
  ) async {
    final controller = Get.find<CartController>();
    if (controller.cartItems.isEmpty) {
      Get.snackbar("Error", "Your cart is empty");
      return;
    }

    try {
      final user = authController.user.value;
      if (user == null) {
        Get.snackbar("Error", "You must be logged in to place an order");
        return;
      }

      Get.dialog(
        const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        barrierDismissible: false,
      );

      final order = OrderModel(
        id: '',
        userId: user.uid,
        items: controller.cartItems.toList(),
        totalAmount: controller.totalPrice + deliveryFee,
        status: 'Pending',
        orderDate: DateTime.now(),
      );

      await orderRepository.createOrder(order);

      controller.clearCart();
      Get.back(); // Close loading dialog
      Get.offNamed(AppRoutes.success);
    } catch (e) {
      Get.back(); // Close loading dialog
      Get.snackbar("Error", "Failed to place order: $e");
    }
  }
}
