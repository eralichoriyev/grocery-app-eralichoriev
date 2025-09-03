import 'package:flutter/material.dart';
import 'package:grocery_app/Provider/Model/cart_model.dart';
import 'Model/cart_model.dart';

class CartProvider with ChangeNotifier {
  List<CartModel> _carts = [];

  List<CartModel> get carts => _carts;

  set carts(List<CartModel> carts) {
    _carts = carts;
    notifyListeners();
  }

  // add a product to the cart.
  void addCart(Map<String, dynamic> grocery) {
    if (productExist(grocery)) {
      int index = _carts.indexWhere(
        (element) => element.grocery['id'] == grocery['id'],
      );
      _carts[index].quantity = _carts[index].quantity + 1;
    } else {
      _carts.add(CartModel(grocery: grocery, quantity: 1));
    }
    notifyListeners();
  }

  // increase the quantity of product in the cart.
  void addQuantity(Map<String, dynamic> grocery) {
    int index = _carts.indexWhere(
      (element) => element.grocery['id'] == grocery['id'],
    );
    if (index != -1) {
      // ensure the product exist
      _carts[index].quantity = _carts[index].quantity + 1;
      notifyListeners();
    }
  }

  // decrease the quantity of product in the cart.
  void reduceQuantity(Map<String, dynamic> grocery) {
    int index = _carts.indexWhere(
      (element) => element.grocery['id'] == grocery['id'],
    );
    if (index != -1) {
      // ensure the quantity grater than 1
      _carts[index].quantity = _carts[index].quantity - 1;
      notifyListeners();
    } else if (index != -1 && _carts[index] == 1) {
      //removeFromCart(product);
    }
  }

  //check if a product already exist in the cart.
  bool productExist(Map<String, dynamic> grocery) {
    return _carts.indexWhere(
          (element) => element.grocery['id'] == grocery['id'],
        ) !=
        -1;
  }
  //remove product from the cart
  void removeFromCart(Map<String, dynamic> grocery){
    int index = _carts.indexWhere(
          (element) => element.grocery['id'] == grocery['id'],
    );
    if (index != 1) {
      _carts.removeAt(index);
      notifyListeners();
    }
  }
  // calculates the total price of all items in the cart.
  double totalCart() {
    double total = 0;
    for (var i = 0; i < _carts.length; i++) {
      total += _carts[i].quantity *
          double.parse(_carts[i].grocery['price'].toString());
    }
    return total;
  }
}
