import 'package:flutter/material.dart';
import 'fifth_screen.dart';

class FourthScreen extends StatelessWidget {
  const FourthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 25),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(25),
              child: Image.asset(
                'lib/images/house image 3.jpg',
                height: 226,
                width: 214,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(223, 225, 231, 1),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 7),

                // SECOND DOT
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(223, 225, 231, 1),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 7),

                // SECOND DOT
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(16, 130, 68, 1),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Text(
              "Find your perfect rental on Redfin",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(13, 13, 18, 1),
              ),
            ),
            SizedBox(height: 10),
            Text(
              " Lorem ipsum dolor sit amet, consectetur adipiscing \n elit sed do eiusmod tempor incididunt ut labore et \n dolore magna aliqua.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color.fromRGBO(129, 136, 152, 1),
              ),
            ),
            SizedBox(height: 70),
            Container(
              width: 400,
              height: 50,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(16, 130, 68, 1),
                  padding: EdgeInsets.all(16.0),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FifthScreen()),
                  );
                },
                child: Text(
                  "Get Started",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
