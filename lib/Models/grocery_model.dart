import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> uploadDataToFirestore() async {
  final CollectionReference ref =
  FirebaseFirestore.instance.collection("myAppCpollection");
  for (final GroceryModel item in groceries) {
    // Generate a unique ID for each item
    final String id =
        DateTime.now().toIso8601String() + Random().nextInt(1000).toString();
    // Assign the unique ID to the item
    final GroceryModel itemWithId = GroceryModel(
      id: id, // Assign the unique ID
      image: item.image,
      name: item.name,
      price: item.price,
      rating: item.rating,
      description: item.description,
      category: item.category,
    );

    // Upload the item to Firestore
    await ref.doc(id).set(itemWithId.toMap());
  }
}

// final docRef = FirebaseFirestore.instance.collection('groceries').doc();

class GroceryModel {
  String id;
  String image;
  String name;
  dynamic price;
  double rating;
  List<String>? description;
  String category;
  GroceryModel({
    required this.id, // Include ID
    required this.image,
    required this.name,
    required this.price,
    required this.rating,
    required this.description,
    required this.category,
  });

  // Convert GroceryModel to a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id, // Include in Firestore
      'image': image,
      'name': name,
      'price': price,
      'rating': rating,
      'description': description,
      'category': category,
    };
  }
}

List<GroceryModel> groceries = [
  GroceryModel(
    id: '',
    image:
    "https://www.moonvalleynurseries.com/_next/image?url=https%3A%2F%2Fcdn.mvncorp.dev%2Fmedia%2Fproducts%2Fimages%2FRed%20Delicious%20Apples%20On%20Tree&w=3840&q=50",
    name: "Fresh Red Apples",
    price: "3.99",
    rating: 4.8,
    description: [
      "Juicy and crisp red apples, freshly harvested from organic farms. These apples are rich in fiber and vitamins, perfect for a healthy snack.",
      " - Great for making apple pies, fresh juices, or enjoying raw.",
      " - Rich in antioxidants and good for digestion.",
      " - Good for health",
      " - Keep refrigerated for a longer shelf life."
    ],
    category: "Fruits",
  ),
  GroceryModel(
    id: '',
    image:
    "https://www.allrecipes.com/thmb/_piMRxT9zYHP39Lnz6-lObHzEWw=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/AR-6773-simple-whole-wheat-bread-DDMFS-4x3-B-969e7bce922948959cb9e85aa4b2ff0d.jpg",
    name: "Whole Wheat Bread",
    price: "2.49",
    rating: 4.6,
    description: [
      "Soft and freshly baked whole wheat bread, made with natural ingredients. A healthy choice for your daily breakfast and snacks.",
      " - Rich in fiber, aids digestion.",
      " - Perfect for sandwiches and toast.",
      " - Good for health",
      " - No artificial preservatives."
    ],
    category: "Bakery",
  ),
  GroceryModel(
    id: '',
    image:
    "https://assets.clevelandclinic.org/transform/6a0f8d65-4a39-42f8-be4a-6c407004d4a8/coloredCarrots-022521-LD-770x533-1_jpg",
    name: "Organic Carrots",
    price: "2.99",
    rating: 4.8,
    description: [
      "Crunchy and sweet organic carrots, freshly harvested and full of nutrients. Perfect for salads, soups, and snacking.",
      " - Rich in beta-carotene for eye health.",
      " - Good for health",
      " - Adds natural sweetness to dishes.",
      " - Wash thoroughly before use."
    ],
    category: "Vegetables",
  ),
  GroceryModel(
    id: '',
    image:
    "https://media.istockphoto.com/id/171579643/photo/tomato-greenhouse.jpg?s=612x612&w=0&k=20&c=BLtIrrBprkZlIHNfSYIhkm3aebVUjqxsS-Yoqa1ss08=",
    name: "Fresh Tomatoes",
    price: "2.79",
    rating: 4.7,
    description: [
      "Juicy and flavorful tomatoes, freshly picked from the farm. Great for salads, sauces, and cooking.",
      " - Rich in vitamin C and antioxidants.",
      " - Essential for making fresh salsa.",
      " - Store at room temperature for best taste."
          " - Good for health",
    ],
    category: "Vegetables",
  ),
  GroceryModel(
    id: '',
    image: "https://m.media-amazon.com/images/I/71GlRBj5EDL._SL1500_.jpg",
    name: "Golden Potatoes",
    price: "1.99",
    rating: 4.6,
    description: [
      "Versatile and rich in flavor, these golden potatoes are perfect for frying, mashing, or roasting.",
      " - Excellent source of carbohydrates.",
      " - Good for health",
      " - Ideal for making mashed potatoes.",
      " - Store in a cool, dark place."
    ],
    category: "Vegetables",
  ),

  GroceryModel(
    id: '',
    image: "https://nutritionsource.hsph.harvard.edu/wp-content/uploads/2022/04/pexels-antonio-filigno-8538296-1024x657.jpg",
    name: "Avocado",
    price: "1.80",
    rating: 4.5,
    description: [
      "Creamy Hass avocados, rich in healthy fats and vitamins. Ripen at room temperature for best results.",
      " - High in potassium",
      " - Good for health",
      " - No cholesterol",
    ],
    category: "Fruits",
  ),
  GroceryModel(
    id: '',
    image: "https://images.unsplash.com/photo-1586444248902-2f64eddc13df",
    name: "Whole Grain Bread",
    price: "3.99",
    rating: 4.7,
    description: [
      "Freshly baked whole grain bread with oats and seeds. Free from artificial additives and preservatives.",
      " - Good for health",
      " - High in fiber",
      " - Vegan-friendly",
    ],
    category: "Bakery",
  ),
  GroceryModel(
    id: '',
    image:
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRe4umW-iz8lNAirOU0CLJO77JKq2EYEvekXQ&s",
    name: "Premium Beef Steak",
    price: "12.99",
    rating: 4.9,
    description: [
      "Tender and juicy beef steak, perfect for grilling and pan-searing. High in protein and packed with flavor.",
      " - Ideal for BBQ and steak lovers.",
      " - Good for health",
      " - Aged for enhanced tenderness.",
      " - Keep refrigerated at low temperature."
    ],
    category: "Meat",
  ),

  GroceryModel(
    id: '',
    image: "https://downshiftology.com/wp-content/uploads/2023/01/How-To-Make-Air-Fryer-Chicken-5.jpg",
    name: "Chicken Breast",
    price: "5.99",
    rating: 4.5,
    description: [
      "Lean and tender chicken breast, ideal for grilling, baking, or frying.",
      " - High in protein and low in fat.",
      " - Perfect for a healthy diet.",
      " - Great for making salads, sandwiches, and main dishes.",
      " - Keep refrigerated and consume within a few days."
    ],
    category: "Meat",
  ),

  GroceryModel(
    id: '',
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqUoOpkW68WAl9KEEZwFRuQJZ03IqMUYfB2g&s",
    name: "Blueberries",
    price: "3.99",
    rating: 4.8,
    description: [
      "Sweet and tangy blueberries, perfect for smoothies, desserts, and snacks.",
      " - High in antioxidants and vitamin C.",
      " - Promotes brain health and immune system.",
      " - Great for baking and breakfast dishes.",
      " - Store in the refrigerator."
    ],
    category: "Fruits",
  ),
  GroceryModel(
    id: '',
    image: "https://i0.wp.com/post.healthline.com/wp-content/uploads/2019/05/spinach-1296x728-header.jpg?w=1155&h=1528",
    name: "Spinach",
    price: "1.99",
    rating: 4.6,
    description: [
      "Fresh and leafy spinach, ideal for salads, smoothies, and cooking.",
      " - Rich in iron and vitamins A and C.",
      " - Promotes bone health and skin health.",
      " - Perfect for making soups, stews, and side dishes.",
      " - Store in the refrigerator."
    ],
    category: "Vegetables",
  ),
  GroceryModel(
    id: '',
    image: "https://static01.nyt.com/images/2021/04/07/dining/06croissantsrex1/merlin_184841898_ccc8fb62-ee41-44e8-9ddf-b95b198b88db-jumbo.jpg",
    name: "Croissants",
    price: "3.49",
    rating: 4.5,
    description: [
      "Buttery and flaky croissants, perfect for breakfast or snacks.",
      " - Made with high-quality butter and flour.",
      " - Great for sandwiches or with coffee.",
      " - Ideal for a quick and delicious treat.",
      " - Store in a cool, dry place."
    ],
    category: "Bakery",
  ),
  GroceryModel(
    id: '',
    image: "https://www.thepurposefulpantry.com/wp-content/uploads/2021/05/boil-hamburger-feat-1.jpg",
    name: "Ground Beef",
    price: "4.99",
    rating: 4.4,
    description: [
      "Fresh and lean ground beef, perfect for burgers, meatballs, and tacos.",
      " - High in protein and essential nutrients.",
      " - Great for making a variety of dishes.",
      " - Ideal for family meals and gatherings.",
      " - Keep refrigerated and consume within a few days."
    ],
    category: "Meat",
  ),
  GroceryModel(
    id: '',
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQyIc82pMs3TOXur3lFHnjX9ByxYklFBi8z1gcwLQdNO1gx9cJp79wIKVDMCr6n91lsctU&usqp=CAU",
    name: "Oranges",
    price: "2.99",
    rating: 4.7,
    description: [
      "Juicy and sweet oranges, perfect for snacking or juicing.",
      " - High in vitamin C and fiber.",
      " - Promotes immune system and skin health.",
      " - Great for making juices and desserts.",
      " - Store at room temperature."
    ],
    category: "Fruits",
  ),
  GroceryModel(
    id: '',
    image: "https://www.simplyrecipes.com/thmb/v86cVS0MOs9K6NWE_cSYPMqnphw=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Simply-Recipes-Best-Cooked-Broccoli-LEAD-1-bc173d890c834186a63654ea8948eec6.jpg",
    name: "Broccoli",
    price: "1.79",
    rating: 4.6,
    description: [
      "Fresh and crunchy broccoli, ideal for salads, stir-fries, and steaming.",
      " - Rich in vitamins K and C.",
      " - Promotes bone health and immune system.",
      " - Perfect for making healthy side dishes.",
      " - Store in the refrigerator."
    ],
    category: "Vegetables",
  ),
  GroceryModel(
    id: '',
    image: "https://lechefswife.com/wp-content/uploads/2022/03/089A0977.jpg",
    name: "Baguette",
    price: "2.29",
    rating: 4.5,
    description: [
      "Traditional French baguette, perfect for sandwiches or as a side.",
      " - Made with high-quality flour and yeast.",
      " - Great for making bruschetta or garlic bread.",
      " - Ideal for a quick and delicious meal.",
      " - Store in a cool, dry place."
    ],
    category: "Bakery",
  ),
  GroceryModel(
    id: '',
    image: "https://toriavey.com/images/2014/04/MG_5907.jpg",
    name: "Salmon Fillet",
    price: "8.99",
    rating: 4.7,
    description: [
      "Fresh and flavorful salmon fillet, perfect for grilling or baking.",
      " - High in omega-3 fatty acids and protein.",
      " - Promotes heart health and brain health.",
      " - Great for making healthy main dishes.",
      " - Keep refrigerated and consume within a few days."
    ],
    category: "Meat",
  ),
  GroceryModel(
    id: '',
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR0gRT71EwtApQ8ACXCGyfvsCkuxwIXsx2z8Q&s",
    name: "Strawberries",
    price: "3.49",
    rating: 4.8,
    description: [
      "Sweet and juicy strawberries, perfect for desserts, smoothies, and snacks.",
      " - High in vitamin C and antioxidants.",
      " - Promotes skin health and immune system.",
      " - Great for making jams and desserts.",
      " - Store in the refrigerator."
    ],
    category: "Fruits",
  ),
];
