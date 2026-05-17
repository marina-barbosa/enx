import 'package:enx/pages/login.dart';
import 'package:enx/pages/sexual_orientation_profile.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the ROOT of your app.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Enx',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: SexualOrientationProfile(),
      // home: Login(),
    );
  }
}
