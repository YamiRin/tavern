import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/sales.dart';

class SalesProvider with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Sales>> get salesStream {
    return _db.collection('order_items').snapshots().map((snapshot) {
      final Map<String, Sales> salesMap = {};
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final menuName = data['menuName'] as String;
        final price = (data['price'] as num).toDouble();

        salesMap.update(
          menuName,
          (existing) => Sales(
            menuName: menuName,
            quantity: existing.quantity + 1,
            total: existing.total + price,
          ),
          ifAbsent: () => Sales(
            menuName: menuName,
            quantity: 1,
            total: price,
          ),
        );
      }
      return salesMap.values.toList();
    });
  }
}
