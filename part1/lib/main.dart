import 'package:flutter/material.dart';
import 'screens/delivery_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Delivery", // Application title
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple), // Global app theme
      home: const DeliveryListScreen(),
    );
  }
}
