import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class FavoriteProvider with ChangeNotifier {
  List<String> _favoriteIds = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<String> get favourites => _favoriteIds;

  FavoriteProvider(){
    loadFavorite();
  }
  void toggleFavorite(Map<String, dynamic> product) async {
    final productId = product['id'];
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
      await _removeFavorite(productId);
    } else {
      _favoriteIds.add(productId);
      await _addFavorite(productId);
    }
    notifyListeners();
  }

  // check if a product is favorited
  bool isExist(Map<String, dynamic> product) {
    final productId = product['id'];
    if (productId == null || productId is! String) {
      return false;
    }
    return _favoriteIds.contains(productId);
  }

  // add favorites to Firestore
  Future<void> _addFavorite(String productId) async {
    try {
      await _firestore.collection("useFavorite").doc(productId).set({
        'isFavorite': true,
        'productId': productId,
      });
    } catch (e) {
      print(e.toString());
    }
  }

  // remove favorites from Firestore
  Future<void> _removeFavorite(String productId) async {
    try {
      await _firestore.collection("useFavorite").doc(productId).delete();
    } catch (e) {
      print(e.toString());
    }
  }
  //load favorites from firestore

  Future<void> loadFavorite() async {
    try {
      QuerySnapshot snapshot =
      await _firestore.collection("useFavorite").get();
      _favoriteIds = snapshot.docs.map((doc) => doc.id).toList();
    } catch (e) {
      _favoriteIds = [];
      print(e.toString());
    }
    notifyListeners();
  }
  // static method to access the provider from any context
static FavoriteProvider of (BuildContext context, {bool listen = true}) {
    return Provider.of<FavoriteProvider>(
      context,
      listen: listen,
    );
}
}
