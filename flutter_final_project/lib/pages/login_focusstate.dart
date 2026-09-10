import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/login_emptystate.dart';
import 'package:flutter_final_project/util/apiservice.dart';


class LoginFocusstate extends StatelessWidget {
  LoginFocusstate({super.key});
  final api = APIservices(NetworkClient());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create Your Account",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(13, 13, 18, 1),
                ),
              ),
              Text(
                "Lorem Ipsum is simply dummy text of the printing and \n typesetting industry.",
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(129, 136, 152, 1),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Full Name",
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(13, 13, 18, 1),
                  fontWeight: FontWeight(500),
                ),
              ),

              TextFormField(
                decoration: InputDecoration(
                  labelText: "Enter your name",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Phone Number",
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(13, 13, 18, 1),
                  fontWeight: FontWeight(500),
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Enter your number",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Email",
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(13, 13, 18, 1),
                  fontWeight: FontWeight(500),
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Enter your email",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Password",
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(13, 13, 18, 1),
                  fontWeight: FontWeight(500),
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Enter your password",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(16, 130, 68, 1),
                  padding: EdgeInsets.symmetric(horizontal: 570, vertical: 18),
                ),
                onPressed: () {},
                child: Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Center(
                child: Center(
                  child: Text(
                    "By registering you agree to \n terms and conditions",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromRGBO(129, 136, 152, 1),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(alignment: Alignment.center),
                  Text(
                    "Already have an account?",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromRGBO(129, 136, 152, 1),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginEmptystate(),
                        ),
                      );
                    },
                    child: Text(
                      "Sign in",
                      style: TextStyle(
                        fontSize: 14,
                        color: Color.fromRGBO(16, 130, 68, 1),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
