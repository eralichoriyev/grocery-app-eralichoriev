import 'package:flutter/material.dart';
import 'package:grocery_app/Utils/contants.dart';
import 'package:grocery_app/Views/cart_screen.dart';
import 'package:grocery_app/Views/favorite_screen.dart';
import 'package:grocery_app/Views/grocery_home_page.dart';
import 'package:grocery_app/Views/profile_screen.dart';
import 'package:iconsax/iconsax.dart';

class GroceryAppMainScreen extends StatefulWidget {
  const GroceryAppMainScreen({super.key});

  @override
  State<GroceryAppMainScreen> createState() => _GroceryAppMainScreenState();
}

class _GroceryAppMainScreenState extends State<GroceryAppMainScreen> {
  int selectedIndex = 0;
  final List pages = [
    const GroceryHomePage(),
    const FavoriteScreen(),
    const CartScreen(),
    const ProfileScreen(),
    const Scaffold(
      body: Center(
        child: Text("Profile"),
      ),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: primaryColor,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        unselectedItemColor: Colors.black45,
        elevation: 0,
        backgroundColor: secondaryColor,
          type: BottomNavigationBarType.fixed,
          onTap: (value){
             setState(() {
               selectedIndex = value;
             });
          },
        items: const [
          BottomNavigationBarItem(icon: Icon(Iconsax.home),
          activeIcon: Icon(Iconsax.home5),
          label: "Home",
          ),
          BottomNavigationBarItem(icon: Icon(Iconsax.heart5),
            activeIcon: Icon(Iconsax.heart5),
            label: "Favorite",
          ),
          BottomNavigationBarItem(icon: Icon(Iconsax.shopping_cart5),
            activeIcon: Icon(Iconsax.shopping_cart5),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person),
            activeIcon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
      body: pages[selectedIndex],
    );
  }
}
