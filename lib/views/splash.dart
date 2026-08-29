import 'package:flutter/material.dart';
import 'package:flutter_hw_4_pages/views/login.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nav();
  }

  Future<void> nav() async {
    await Future.delayed(Duration(seconds: 3));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Login()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
        "assets/images/controller.png",
        height: 100,
        width: 100,
        fit: .contain,
            ),
      ),
    );
  }
}
