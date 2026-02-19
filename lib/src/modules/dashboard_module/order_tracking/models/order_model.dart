import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/models/food_item_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<FoodItem> items;
  final double totalAmount;
  final String status;
  final DateTime orderDate;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount,
      'status': status,
      'orderDate': Timestamp.fromDate(orderDate),
    };
  }

  factory OrderModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return OrderModel(
      id: snapshot.id,
      userId: data['userId'] ?? '',
      items: (data['items'] as List<dynamic>)
          .map((item) => FoodItem.fromJson(item))
          .toList(),
      totalAmount: (data['totalAmount'] ?? 0).toDouble(),
      status: data['status'] ?? 'Pending',
      orderDate: (data['orderDate'] as Timestamp).toDate(),
    );
  }
}
