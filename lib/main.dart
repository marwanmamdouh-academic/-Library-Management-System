import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/Provider/AuthProvider.dart';
import 'package:untitled2/Provider/BookProvider.dart';
import 'package:untitled2/Screens/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
    ChangeNotifierProvider(create:(context) =>AuthProvider(),),
      ChangeNotifierProvider(create:(context) =>BookProvider(),)
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    ),
    );
  }
}
