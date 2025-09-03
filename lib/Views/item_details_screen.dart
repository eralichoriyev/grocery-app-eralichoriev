import 'package:flutter/material.dart';
import 'package:grocery_app/Widgets/unit_conversation.dart';
import 'package:provider/provider.dart';

import '../Provider/cart_provider.dart';
import '../Utils/contants.dart';
import '../Widgets/cart_icon.dart';

class ItemDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> grocery;

  const ItemDetailsScreen({super.key, required this.grocery});

  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        backgroundColor: secondaryColor,
        elevation: 0,
        centerTitle: true,
        title: Text("Product Details", style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(onPressed: () {}, icon: const CartIcon()
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              grocery['image'],
              height: 350,
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 10),
            Text(
              grocery['name'],
              style: TextStyle(
                fontSize: 27,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.stars, color: Colors.amber[700]),
                const SizedBox(width: 5),
                Text(
                  grocery['rating'].toString(),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  "${grocery['price']} /${getUnit(grocery['category'])}",
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1,
                  ),
                ),
              ],
            ),
            Text(
              grocery['category'],
              style: const TextStyle(
                fontSize: 18,
                color: primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            //for description
            SizedBox(height: 15),
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 15, bottom: 5),
                child: Text(
                  "Description",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    (grocery['description'] as List<dynamic>?)
                        ?.map(
                          (item) => Text(
                            item.toString(),
                            style: TextStyle(fontSize: 17, color: Colors.black),
                          ),
                        )
                        .toList() ??
                    [const Text("no description available")],
              ),
            ),
            const SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 130,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: primaryColor,
                      ),
                      child: Text(
                        "Buy",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      width: 180,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: primaryColor,
                      ),
                      child: GestureDetector(
                        onTap: (){
                          cartProvider.addCart(grocery);
                        },
                        child: Text(
                          "Add to cart",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
