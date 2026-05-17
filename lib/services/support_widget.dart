import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle whiteBoldTextStyle(
    BuildContext context,
    double size, {
    Color color = Colors.white,
  }) {
    return TextStyle(
      color: color,
      fontWeight: FontWeight.bold,
      fontSize: MediaQuery.of(context).size.width * size,
    );
  }
}
