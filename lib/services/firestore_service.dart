import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/cart_item.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveOrder({
    required List<CartItem> items,
    required double total,
  }) async {
    final user = FirebaseAuth.instance.currentUser;

    print(user?.uid);
    print(user?.email);

    if (user == null) return;

    await _firestore.collection('orders').add({
      'userId': user.uid,
      'userEmail': user.email,
      'total': total,
      'status': 'Placed',
      'date': Timestamp.now(),
      'items': items.map((item) {
        return {
          'name': item.product.name,
          'price': item.product.price,
          'quantity': item.quantity,
        };
      }).toList(),
    });
  }
}
