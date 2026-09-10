import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/verification_code.dart';

class CreateNewpassword extends StatelessWidget {
  const CreateNewpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => VerificationCode()),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Create New Password",
              style: TextStyle(
                fontSize: 24,
                color: Color.fromRGBO(13, 13, 18, 1),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Lorem Ipsum is simply dummy text of the printing and\ntypesetting industry.",
              style: TextStyle(
                fontSize: 14,
                color: Color.fromRGBO(129, 136, 152, 1),
              ),
            ),
            SizedBox(height: 60),
            Text(
              "New Password",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight(500),
                color: Color.fromRGBO(13, 13, 18, 1),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                labelText: "",
                labelStyle: TextStyle(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromRGBO(223, 225, 231, 1),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Confirm Password",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight(500),
                color: Color.fromRGBO(13, 13, 18, 1),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                labelText: "",
                labelStyle: TextStyle(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromRGBO(223, 225, 231, 1),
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
