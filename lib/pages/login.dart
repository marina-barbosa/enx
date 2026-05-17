import "package:flutter/material.dart";

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  late double width;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF0050), // deep pink
              Color(0xFFFF4267),
              Color(0xFFFF7961),
              Color(0xFFFFA36C), // orange ish
            ],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 50.0),
            Image.asset('assets/images/logo.png', height: 350, width: 350, fit: BoxFit.cover),
            Text("Ao tocar em 'Continuar', você concorda com nossos Termos.\nSaiba como processamos seus dados em nossa\nPolítica de Privacidade e Política de Cookies.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontSize: width * 0.030)),
            SizedBox(height: 40.0),
            Container(
              padding: EdgeInsets.only(left: 20.0, right: 20.0),
              height: 60,
              margin: EdgeInsets.only(left: 40.0, right: 40.0),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Row(
                children: [
                  Image.asset('assets/images/google1.png', height: 50, width: 50, fit: BoxFit.cover),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}