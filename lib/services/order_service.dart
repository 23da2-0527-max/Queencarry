import 'package:cloud_firestore/cloud_firestore.dart';
import 'base_service.dart';

class QueenCarryOrderService extends BaseQueenCarryService {
  // Place order
  Future<String?> placeOrder({
    required List<Map<String, dynamic>> items,
    required String fullName,
    required String address,
    required String city,
    required String phone,
    required String paymentMethod,
    required int totalAmount,
  }) async {
    try {
      if (uid.isEmpty) return "User not logged in";

      await ordersCollection.add({
        'userId': uid,
        'items': items,
        'deliveryDetails': {
          'fullName': fullName,
          'address': address,
          'city': city,
          'phone': phone,
        },
        'paymentMethod': paymentMethod,
        'totalAmount': totalAmount,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  // Get user orders
  Stream<QuerySnapshot> getOrders() {
    if (uid.isEmpty) return const Stream.empty();
    return ordersCollection
        .where('userId', isEqualTo: uid)
        .snapshots();
  }
}
