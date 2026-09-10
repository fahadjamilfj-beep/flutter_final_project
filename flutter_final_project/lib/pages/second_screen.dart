import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const _FourthScreen()),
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
                'lib/images/house image 1.jpg',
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
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(16, 130, 68, 1),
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
                    color: Color.fromRGBO(223, 225, 231, 1),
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
              "Lorem ipsum dolor sit amet, consectetur adipiscing \n elit sed do eiusmod tempor incididunt ut labore et \n dolore magna aliqua.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color.fromRGBO(129, 136, 152, 1),
              ),
            ),

            SizedBox(height: 30),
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
                    MaterialPageRoute(builder: (context) => const _ThirdScreen()),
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

class _ThirdScreen extends StatelessWidget {
  const _ThirdScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Third screen')),
    );
  }
}

class _FourthScreen extends StatelessWidget {
  const _FourthScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Fourth screen')),
    );
  }
}
