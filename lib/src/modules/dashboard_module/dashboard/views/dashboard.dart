import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/dashboard/controller/dashboard_controller.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/views/home_view.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/views/cart_screen.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/order_tracking/views/order_history_view.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/profile/views/profile_view.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Obx(
          () => IndexedStack(
            index: controller.tabIndex.value,
            children: const [
              HomeView(),
              CartScreen(),
              OrderHistoryView(),
              ProfileView(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          unselectedItemColor: Colors.grey,
          selectedItemColor: const Color(0xFFD70F64), // Foodpanda Pink
          onTap: controller.changeTabIndex,
          currentIndex: controller.tabIndex.value,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 8,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              activeIcon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              activeIcon: Icon(Icons.receipt_long),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
