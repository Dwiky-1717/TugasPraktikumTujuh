import 'package:flutter/material.dart';
import 'product.dart';

class Cart with ChangeNotifier {
  final List<Product> items = [];

  int get totalItems => items.length;

  void add(Product product) {
    items.add(product);
    notifyListeners();
  }

  void insertAt(int index, Product product) {
    items.insert(index, product);
    notifyListeners();
  }

  void removeAt(int index) {
    items.removeAt(index);
    notifyListeners();
  }
}
