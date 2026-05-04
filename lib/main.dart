import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:map/Home.dart';
import 'package:map/OTP.dart';
import 'package:map/Signup.dart';
import 'package:map/Splash.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: Home()
    );
  }
}

