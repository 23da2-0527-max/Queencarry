import 'package:cloud_firestore/cloud_firestore.dart';
import 'base_service.dart';

class QueenCarryCartService extends BaseQueenCarryService {
  // Add to cart
  Future<void> addToCart(Map<String, dynamic> product) async {
    if (uid.isEmpty) return;

    final cartRef = cartsCollection
        .doc(uid)
        .collection('items')
        .doc(product['name']);

    final doc = await cartRef.get();
    final int quantityToAdd = product['quantity'] ?? 1;

    if (doc.exists) {
      await cartRef.update({
        'quantity': FieldValue.increment(quantityToAdd),
      });
    } else {
      await cartRef.set({
        'name': product['name'],
        'price': product['price'],
        'image': product['image'],
        'quantity': quantityToAdd,
        'addedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // Get cart items
  Stream<QuerySnapshot> getCartItems() {
    if (uid.isEmpty) return const Stream.empty();
    return cartsCollection
        .doc(uid)
        .collection('items')
        .snapshots();
  }

  // Remove from cart
  Future<void> removeFromCart(String productName) async {
    if (uid.isEmpty) return;
    await cartsCollection
        .doc(uid)
        .collection('items')
        .doc(productName)
        .delete();
  }

  // Update quantity
  Future<void> updateQuantity(String productName, int quantity) async {
    if (uid.isEmpty) return;
    if (quantity <= 0) {
      await removeFromCart(productName);
    } else {
      await cartsCollection
          .doc(uid)
          .collection('items')
          .doc(productName)
          .update({'quantity': quantity});
    }
  }

  // Clear cart
  Future<void> clearCart() async {
    if (uid.isEmpty) return;
    final items = await cartsCollection
        .doc(uid)
        .collection('items')
        .get();

    for (var doc in items.docs) {
      await doc.reference.delete();
    }
  }
}
