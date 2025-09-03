import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:grocery_app/Provider/favorite_provider.dart';
import 'package:grocery_app/Views/grocery_app_main_screen.dart';
import 'package:provider/provider.dart';
import 'Provider/cart_provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        //for cart provider
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: GroceryAppMainScreen(),
      ),
    );
  }
}

//
// class UploadData extends StatelessWidget {
//   const UploadData({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body: Center(
//           child: ElevatedButton(
//               onPressed: (){
//                 // uploadDataToFirestore();
//             uploadCategoryDataToFirestore();
//           }, child: const Text('upload the data')),
//         ),
//       )
//     );
//   }
// }
