import 'package:flutter/material.dart';
import 'fourth_screen.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FourthScreen()),
              );
            },
            icon: Text(
              "skip",
              style: TextStyle(
                fontSize: 14,
                color: Color.fromRGBO(16, 130, 68, 1),
              ),
            ),
          ),
          SizedBox(width: 20),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 25),

            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(25),
              child: Image.asset(
                'lib/images/house image 2.jpg',
                height: 226,
                width: 214,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 25),

            // THREE DOTS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // FIRST DOT
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(223, 225, 231, 1),
                    shape: BoxShape.circle,
                  ),
                ),

                const SizedBox(width: 7),

                // SECOND DOT - ACTIVE
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(16, 130, 68, 1),
                    shape: BoxShape.circle,
                  ),
                ),

                const SizedBox(width: 7),

                // THIRD DOT
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(223, 225, 231, 1),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            Text(
              "Lorem ipsum dolor sit amet, consectetur \n"
              "adipiscing elit sed do eiusmod tempor \n"
              "incididunt ut labore et dolore magna aliqua.",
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
                    MaterialPageRoute(builder: (context) => FourthScreen()),
                  );
                },
                child: Text(
                  "Continue",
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
