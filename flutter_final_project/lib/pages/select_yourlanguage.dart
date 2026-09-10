import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/create_newpassword.dart';

class SelectYourlanguage extends StatefulWidget {
  const SelectYourlanguage({super.key});

  @override
  State<SelectYourlanguage> createState() => _SelectYourlanguageState();
}

class _SelectYourlanguageState extends State<SelectYourlanguage> {
  String? selectedLanguage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CreateNewpassword()),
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
              "Select your Language",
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
            SizedBox(height: 50),
            Text(
              "Language",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight(600)),
            ),
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedLanguage,
              items: [
                DropdownMenuItem(value: "English", child: Text("English")),
                DropdownMenuItem(value: "Urdu", child: Text("Urdu")),
                DropdownMenuItem(value: "Chinese", child: Text("Chinese")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value;
                });
              },
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
          ],
        ),
      ),
    );
  }
}
