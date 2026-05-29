import 'package:cloud_firestore/cloud_firestore.dart';
import 'base_service.dart';

class QueenCarryProfileService extends BaseQueenCarryService {
  // Get user profile stream
  Stream<DocumentSnapshot> getUserData() {
    if (uid.isEmpty) return const Stream.empty();
    return usersCollection.doc(uid).snapshots();
  }

  // Update profile
  Future<String?> updateProfile({
    required String name,
    required String phone,
  }) async {
    try {
      if (uid.isEmpty) return "User not logged in";
      await usersCollection.doc(uid).update({
        'name': name,
        'phone': phone,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return null;
    } catch (e) {
      return e.toString();
    }
  }
}
