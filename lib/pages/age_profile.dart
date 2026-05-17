import 'package:enx/services/support_widget.dart';
import 'package:flutter/material.dart';

class AgeProfile extends StatefulWidget {
  const AgeProfile({super.key});

  @override
  State<AgeProfile> createState() => _AgeProfileState();
}

class _AgeProfileState extends State<AgeProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        margin: EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            SizedBox(height: 80),
            Text(
              "Qual sua \nidade?",
              style: AppWidget.whiteBoldTextStyle(context, 0.065),
            ),
            TextField(),
            SizedBox(height: 10),
            Text(
              "Menores de 18 são proibidos aqui, xispa.",
              style: AppWidget.whiteBoldTextStyle(
                context,
                0.03,
                color: Colors.grey,
              ),
            ),
            Spacer(),
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50.0),
              ),
              child: Center(
                child: Text(
                  "Continuar",
                  style: AppWidget.whiteBoldTextStyle(context, 0.04, color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 20)
          ],
        ),
      ),
    );
  }
}
