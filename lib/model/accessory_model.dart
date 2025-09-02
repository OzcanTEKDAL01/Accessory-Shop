import 'package:flutter/material.dart';

class AccessoryModel extends ChangeNotifier {
  //list of Accesory item
  final List _accessoryItem = [
    //[itemName, price, image, count]
    ["Kulaklık", "199.00", "assets/images/kulaklik.png", 0],
    ["Kablosuz Kulaklık", "159.00", "assets/images/kulaklik_1.png", 0],
    ["Kablolu Kulaklık", "99.00", "assets/images/kulaklik_2.png", 0],
  ];

  final List _cartList = [];

  get accessoryItem => _accessoryItem;

  get cartList => _cartList;

  void addCartItem(int index) {
    _cartList.add(_accessoryItem[index]);
    notifyListeners();
  }

  void removeCartItem(int index) {
    _cartList.removeAt(index);
    notifyListeners();
  }

  String calculateTotal() {
    double totalPrice = 0;
    for (var i = 0; i < _cartList.length; i++) {
      totalPrice += double.parse(_cartList[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
}
