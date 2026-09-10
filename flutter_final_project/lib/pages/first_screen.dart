import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/second_screen.dart';

class FisrtScreen extends StatefulWidget {
  const FisrtScreen({super.key});

  @override
  State<FisrtScreen> createState() => _FisrtScreenState();
}

class _FisrtScreenState extends State<FisrtScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SecondScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(16, 130, 68, 1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Text(
              "Luxeyline",
              style: TextStyle(
                color: Color.fromRGBO(255, 255, 255, 1),
                fontSize: 40,
              ),
            ),
            Spacer(flex: 2),
            Center(
              child: Text(
                "Version 1.56.2",
                style: TextStyle(
                  fontSize: 14,
                  letterSpacing: -1,
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
              ),
            ),
            Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
