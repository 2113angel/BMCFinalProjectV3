import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  static Future<void> addProduct({
    required String name,
    required double price,
    required String imageUrl,
  }) async {
    await FirebaseFirestore.instance.collection('products').add({
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
