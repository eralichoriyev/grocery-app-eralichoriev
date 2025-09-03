import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> uploadCategoryDataToFirestore() async {
  final CollectionReference ref =
  FirebaseFirestore.instance.collection('Category');
  for (final CategoryModel place in groceryCategory) {
    final String id = DateTime.now().toIso8601String() +
        Random().nextInt(1000).toString();
    await ref.doc(id).set(place.toMap());
  }
}

class CategoryModel {
  String image;
  String name;

  CategoryModel({
    required this.image,
    required this.name,
  });

  // Convert GroceryModel to a Map
  Map<String, dynamic> toMap() {
    return {
      'image': image,
      'name': name,
    };
  }
}

List<CategoryModel> groceryCategory = [
  CategoryModel(
    image:
    "https://media.istockphoto.com/id/1128687123/pl/zdjęcie/torba-na-zakupy-pełna-świeżych-warzyw-i-owoców.jpg?s=2048x2048&w=is&k=20&c=pRPyw5UZPT9a4-hWvFlRMV6Lemylx1DjY2-uG86m4kg=",
    name: "Vegetables",
  ),
  CategoryModel(
    image:
    "https://cdn.pixabay.com/photo/2024/01/31/17/25/lemons-8544478_1280.jpg",
    name: "Fruits",
  ),
  CategoryModel(
    image:
    "https://cdn.pixabay.com/photo/2019/03/10/16/22/bread-4046506_1280.jpg",
    name: "Bakery",
  ),
  CategoryModel(
    image:
    "https://cdn.pixabay.com/photo/2015/08/14/17/56/herbs-888734_1280.jpg",
    name: "Spices",
  ),
  CategoryModel(
    image:
    "https://cdn.pixabay.com/photo/2021/02/27/13/03/meat-6054511_1280.jpg",
    name: "Meat",
  ),
];
