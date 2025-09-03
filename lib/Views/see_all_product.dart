import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Utils/contants.dart';
import 'package:grocery_app/Widgets/cart_icon.dart';
import 'package:grocery_app/Widgets/grocery_items.dart';
import 'package:grocery_app/Widgets/my_search_bar.dart';

import '../Models/category_model.dart';
import 'item_details_screen.dart';

class SeeAllProduct extends StatefulWidget {
  const SeeAllProduct({super.key});

  @override
  State<SeeAllProduct> createState() => _SeeAllProductState();
}

class _SeeAllProductState extends State<SeeAllProduct> {
  List<Map<String, dynamic>> groceryItems = [];
  List<Map<String, dynamic>> filterItems = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAllProduct();
  }

  Future<void> fetchAllProduct() async {
    setState(() {
      isLoading = true;
    });
    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await FirebaseFirestore
          .instance
          .collection('myAppCpollection')
          .get();
      setState(() {
        groceryItems = snapshot.docs.map((docs) => docs.data()).toList();
        //initialize filtered items with all items
        filterItems = groceryItems;
        isLoading = false;
      });
    } catch (e) {
      print(e.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  //method to filter items based on the search query

  void searchfilterItems(String query) {
    if (query.isEmpty) {
      setState(() {
        filterItems = groceryItems; // show all items if query is empty
      });
    } else {
      setState(() {
        filterItems = groceryItems.where((item) {
          return item['name'].toString().toLowerCase().contains(
            query.toLowerCase(),
          );
        }).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        backgroundColor: secondaryColor,
        elevation: 0,
        centerTitle: true,



        title: Text(
          'All Grocery product',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const CartIcon()),
          const SizedBox(width: 15),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator()) // Center
          : SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MySearchBar(onSearch: searchfilterItems),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 740,
                        width: double.maxFinite,
                        child: GridView.builder(
                          itemCount: filterItems.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 13,
                                mainAxisSpacing: 15,
                                childAspectRatio: 0.662,
                              ),
                          itemBuilder: (context, index) {

                            return GestureDetector(



                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ItemDetailsScreen(
                                      grocery: groceryItems[index],
                                    ),
                                  ),
                                );
                              },



                              child: GroceryItems(grocery: filterItems[index]
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ), // Padding
              ), // SafeArea
            ), // SingleChildScrollView
    );
  }
}
