import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class BaseQueenCarryService {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  String get uid {
    final user = auth.currentUser;
    if (user == null) return '';
    return user.uid;
  }

  // Collection names for the QueenCarry brand
  CollectionReference get usersCollection => db.collection('queencarry_users');
  CollectionReference get cartsCollection => db.collection('queencarry_carts');
  CollectionReference get ordersCollection => db.collection('queencarry_orders');
}
