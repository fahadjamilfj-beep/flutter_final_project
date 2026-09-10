import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/select_language_listscreen.dart';

class LanguageListScreen extends StatefulWidget {
  const LanguageListScreen({super.key});

  @override
  State<LanguageListScreen> createState() => _LanguageListScreenState();
}

class _LanguageListScreenState extends State<LanguageListScreen> {
  String currentSelected = "English (US)";

  final List<Map<String, dynamic>> languages = [
    {"name": "English (US)", "flag": "🇺🇸"},
    {"name": "French", "flag": "🇫🇷"},
    {"name": "Indonesia", "flag": "🇮🇩"},
    {"name": "German", "flag": "🇩🇪"},
    {"name": "Italian", "flag": "🇮🇹"},
    {"name": "Russian", "flag": "🇷🇺"},
    {"name": "Spanish", "flag": "🇪🇸"},
    {"name": "Portuguese", "flag": "🇵🇹"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Select language",
          style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: languages.length,
        itemBuilder: (context, index) {
          final lang = languages[index];
          final isSelected = currentSelected == lang["name"];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? const Color.fromRGBO(16, 130, 68, 1) : Colors.grey.shade300,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Text(lang["flag"], style: const TextStyle(fontSize: 24)),
              title: Text(lang["name"], style: const TextStyle(fontWeight: FontWeight.w500)),
              trailing: isSelected
                  ? const Icon(Icons.check_circle, color: Color.fromRGBO(16, 130, 68, 1))
                  : null,
              onTap: () {
                setState(() {
                  currentSelected = lang["name"];
                });
                Navigator.pop(context);
              },
            ),
          );
        },
      ),
    );
  }
}