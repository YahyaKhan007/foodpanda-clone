import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/models/food_item_model.dart';
import 'package:foodpandaclome/src/modules/dashboard_module/home_screen/utils/food_data.dart';

class HomeRepository {
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance; // Commented out for now

  Stream<List<FoodItem>> getFoodItems() {
    // Return static data as a stream
    return Stream.value(staticFoodItems);

    // Uncomment to use Firestore:
    // return _firestore.collection('food_items').snapshots().map((snapshot) {
    //   return snapshot.docs.map((doc) => FoodItem.fromSnapshot(doc)).toList();
    // });
  }
}
