import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  // READ: Get available food items
  Future<QuerySnapshot<Map<String, dynamic>>>
  getAvailableFoods() {
    return _firestore
        .collection('foods')
        .where('available', isEqualTo: true)
        .get();
  }

  // READ: Get customer profile
  Future<DocumentSnapshot<Map<String, dynamic>>>
  getCustomerProfile(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .get();
  }
// READ: Get real-time customer profile
  Stream<DocumentSnapshot<Map<String, dynamic>>>
  getCustomerProfileStream(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .snapshots();
  }
  // UPDATE: Update customer profile
  Future<void> updateCustomerProfile(
      String userId,
      Map<String, dynamic> data,
      ) {
    return _firestore
        .collection('users')
        .doc(userId)
        .set(data, SetOptions(merge: true));
  }

  // CREATE: Place a new order
  Future<DocumentReference<Map<String, dynamic>>>
  placeOrder(Map<String, dynamic> orderData) {
    return _firestore
        .collection('orders')
        .add(orderData);
  }

  // READ: Get customer order history
  Stream<QuerySnapshot<Map<String, dynamic>>>
  getCustomerOrders(String userId) {
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .snapshots();
  }
}