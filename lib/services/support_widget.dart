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

  static Widget selectCard({
    required BuildContext context,
    required String title,
    required String description,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          border: Border.all(color: Colors.white, width: 2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: whiteBoldTextStyle(
                context,
                0.045,
                color: isSelected ? Colors.black : Colors.white,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              description,
              style: whiteBoldTextStyle(
                context,
                0.033,
                color: isSelected ? Colors.black87 : Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
