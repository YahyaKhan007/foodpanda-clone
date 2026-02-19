import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:foodpandaclome/src/core/utils/app_colors.dart';
import 'package:foodpandaclome/src/core/utils/app_routes.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/order_tracking/models/order_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  OrderModel? order;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    if (Get.arguments != null && Get.arguments is OrderModel) {
      order = Get.arguments as OrderModel;
      _updateStepFromStatus(order!.status);
    } else {
      _simulateProgress();
    }
  }

  void _updateStepFromStatus(String status) {
    switch (status) {
      case 'Pending':
        _currentStep = 0;
        break;
      case 'Confirmed':
        _currentStep = 1;
        break;
      case 'Prepared':
        _currentStep = 2;
        break;
      case 'Out for Delivery':
        _currentStep = 3;
        break;
      case 'Delivered':
        _currentStep = 4;
        break;
      default:
        _currentStep = 0;
    }
  }

  void _simulateProgress() async {
    for (int i = 0; i < 4; i++) {
      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        setState(() {
          _currentStep = i + 1;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. Simulated Map Background
          Column(
            children: [
              Expanded(
                flex: 5,
                child: Container(
                  width: double.infinity,
                  color: Colors.grey[200],
                  child: Stack(
                    children: [
                      // Placeholder Map Image
                      CachedNetworkImage(
                        imageUrl:
                            "https://images.unsplash.com/photo-1524661135-423995f22d0b?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        color: Colors.white.withAlpha(200),
                        colorBlendMode: BlendMode.lighten,
                      ),
                      // Back Button
                      Positioned(
                        top: 50,
                        left: 20,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.black,
                            ),
                            onPressed: () {
                              if (Navigator.canPop(context)) {
                                Get.back();
                              } else {
                                Get.offAllNamed(AppRoutes.dashboard);
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Expanded(flex: 4, child: SizedBox()), // Space for sheet
            ],
          ),

          // 2. Bottom Sheet Content
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.55,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 20,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Drag Handle
                      Center(
                        child: Container(
                          width: 40,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Time & Status
                      Center(
                        child: Column(
                          children: [
                            const Text(
                              "Estimated Delivery",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              order != null
                                  ? DateFormat('hh:mm a').format(
                                      order!.orderDate.add(
                                        const Duration(minutes: 45),
                                      ),
                                    )
                                  : '05:30 PM',
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Rider Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50], // Very light grey
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey[100]!),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 24,
                              backgroundImage: NetworkImage(
                                "https://images.unsplash.com/photo-1633332755192-727a05c4013d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80",
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "James Anderson",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "Your Rider • 4.9 ★",
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Call Action
                            CircleAvatar(
                              backgroundColor: AppColors.primary.withAlpha(30),
                              child: const Icon(
                                Icons.phone,
                                color: AppColors.primary,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            // Message Action
                            CircleAvatar(
                              backgroundColor: AppColors.primary.withAlpha(30),
                              child: const Icon(
                                Icons.message,
                                color: AppColors.primary,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                      const Text(
                        "Order Status",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Timeline
                      _buildTimelineStep(
                        title: "Order Placed",
                        subtitle: "We have received your order",
                        time: "04:30 PM",
                        isActive: _currentStep >= 0,
                        isFirst: true,
                        icon: Icons.receipt_long,
                      ),
                      _buildTimelineStep(
                        title: "Confirmed",
                        subtitle: "Restaurant has confirmed",
                        time: "04:32 PM",
                        isActive: _currentStep >= 1,
                        icon: Icons.thumb_up_alt_outlined,
                      ),
                      _buildTimelineStep(
                        title: "Prepared",
                        subtitle: "Your food is being prepared",
                        time: "04:45 PM",
                        isActive: _currentStep >= 2,
                        icon: Icons.local_dining,
                      ),
                      _buildTimelineStep(
                        title: "Out for Delivery",
                        subtitle: "Rider is heading to you",
                        time: "05:00 PM",
                        isActive: _currentStep >= 3,
                        icon: Icons.delivery_dining,
                      ),
                      _buildTimelineStep(
                        title: "Delivered",
                        subtitle: "Enjoy your meal!",
                        time: "05:15 PM",
                        isActive: _currentStep >= 4,
                        isLast: true,
                        icon: Icons.home_work_outlined,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep({
    required String title,
    required String subtitle,
    required String time,
    required bool isActive,
    required IconData icon,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            if (!isFirst)
              Container(
                width: 2,
                height: 20,
                color: isActive ? AppColors.primary : Colors.grey[200],
              ),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isActive ? AppColors.primary : Colors.grey[300]!,
                  width: 2,
                ),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withAlpha(100),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Icon(
                icon,
                color: isActive ? Colors.white : Colors.grey[400],
                size: 20,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40, // Length of line to next item
                color:
                    isActive &&
                        _currentStep >
                            _getStepIndex(title) // Logic trick
                    ? AppColors.primary
                    : Colors.grey[200],
                // Simple logic: if this step is active, the line *below* it should be colored
                // ONLY if the *next* step is also active.
                // For simplicity here: standard tracking logic often colors line if 'next' is reached.
                // Let's keep it simple: line is colored if THIS step is done.
              ),
          ],
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isActive ? Colors.black87 : Colors.grey[500],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),
                Text(
                  isActive ? time : "--:--",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isActive ? Colors.black54 : Colors.grey[300],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Helper to determine index for line coloring logic
  int _getStepIndex(String title) {
    switch (title) {
      case "Order Placed":
        return 0;
      case "Confirmed":
        return 1;
      case "Prepared":
        return 2;
      case "Out for Delivery":
        return 3;
      case "Delivered":
        return 4;
      default:
        return 0;
    }
  }
}
