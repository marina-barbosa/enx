import 'package:enx/services/support_widget.dart';
import 'package:flutter/material.dart';

class GenderProfile extends StatefulWidget {
  const GenderProfile({super.key});

  @override
  State<GenderProfile> createState() => _GenderProfileState();
}

class _GenderProfileState extends State<GenderProfile> {
  bool women = true, other1 = false, other2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        margin: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            const SizedBox(height: 80),

            Text(
              "Qual seu \ngênero?",
              style: AppWidget.whiteBoldTextStyle(context, 0.065),
            ),

            const SizedBox(height: 10),

            // MULHER
            GestureDetector(
              onTap: () {
                setState(() {
                  women = true;
                  other1 = false;
                  other2 = false;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(13),
                width: MediaQuery.of(context).size.width,
                height: 50,
                decoration: BoxDecoration(
                  color: women ? Colors.white : Colors.transparent,
                  border: Border.all(color: Colors.white, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Text(
                    "Mulher",
                    style: AppWidget.whiteBoldTextStyle(
                      context,
                      0.04,
                      color: women ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // HOMEM
            GestureDetector(
              onTap: () {
                setState(() {
                  women = false;
                  other1 = true;
                  other2 = false;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(13),
                width: MediaQuery.of(context).size.width,
                height: 50,
                decoration: BoxDecoration(
                  color: other1 ? Colors.white : Colors.transparent,
                  border: Border.all(color: Colors.white, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Text(
                    "Outro1",
                    style: AppWidget.whiteBoldTextStyle(
                      context,
                      0.04,
                      color: other1 ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // OUTRO
            GestureDetector(
              onTap: () {
                setState(() {
                  women = false;
                  other1 = false;
                  other2 = true;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(13),
                width: MediaQuery.of(context).size.width,
                height: 50,
                decoration: BoxDecoration(
                  color: other2 ? Color(0xFFFF0050) : Colors.transparent,
                  border: Border.all(color: Colors.white, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Text(
                    "Outro2",
                    style: AppWidget.whiteBoldTextStyle(
                      context,
                      0.04,
                      color: other2 ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const Spacer(),

            GestureDetector(
              onTap: () {
                // continuar
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: Center(
                  child: Text(
                    "Continuar",
                    style: AppWidget.whiteBoldTextStyle(
                      context,
                      0.04,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}