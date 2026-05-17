import 'package:enx/services/support_widget.dart';
import 'package:flutter/material.dart';

class NameProfile extends StatefulWidget {
  const NameProfile({super.key});

  @override
  State<NameProfile> createState() => _NameProfileState();
}

class _NameProfileState extends State<NameProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        margin: EdgeInsets.only(left: 20, right: 20),
        child: Column(
          crossAxisAlignment:
                CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80),
            Text(
              "Qual seu primeiro \nnome?",
              style: AppWidget.whiteBoldTextStyle(context, 0.065),
            ),
            TextField(),
            SizedBox(height: 10),
            Text(
              "Esse nome será exibido no seu perfil. Não pode ser mudado depois.",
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
