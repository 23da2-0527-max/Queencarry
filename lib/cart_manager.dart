import 'package:flutter/foundation.dart';

class CartManager extends ChangeNotifier {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<Map<String, dynamic>> _items = [];


  List<Map<String, dynamic>> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + (item['quantity'] as int));

  void addItem({
    required String name,
    required String price,
    required String image,
    int quantity = 1,
  }) {
    // Check if item already exists
    int index = _items.indexWhere((item) => item['name'] == name);
    
    // Parse price string like "$35" to int 35
    int numericPrice = int.tryParse(price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

    if (index != -1) {
      _items[index]['quantity'] += quantity;
    } else {
      _items.add({
        'name': name,
        'subtitle': price,
        'quantity': quantity,
        'price': numericPrice,
        'image': image,
      });
    }
    notifyListeners();
  }

  void removeItem(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }

  void clearItems() {
    _items.clear();
    notifyListeners();
  }

  int get subTotal => _items.fold(0, (sum, item) => sum + (item['price'] as int) * (item['quantity'] as int));
}


