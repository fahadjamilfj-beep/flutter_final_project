import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/login_focusstate.dart';

class LoginEmptystate extends StatefulWidget {
  const LoginEmptystate({super.key});

  @override
  State<LoginEmptystate> createState() => _LoginEmptystateState();
}

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: const Center(child: Text('Reset your password')),
    );
  }
}

class _LoginEmptystateState extends State<LoginEmptystate> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isValid = false;
  void initState() {
    super.initState();

    emailController.addListener(checkFields);
    passwordController.addListener(checkFields);
  }

  void checkFields() {
    setState(() {
      isValid =
          emailController.text.contains("@") &&
          passwordController.text.length >= 8;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Welcome Back!",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Color.fromRGBO(13, 13, 18, 1),
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formKey,

              child: Column(
                children: [
                  SizedBox(height: 10),

                  Text(
                    "Lorem Ipsum is simply dummy text of the printing and \n"
                    "typesetting industry.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromRGBO(129, 136, 152, 1),
                    ),
                  ),

                  SizedBox(height: 20),

                  // EMAIL
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(13, 13, 18, 1),
                      ),
                    ),
                  ),

                  SizedBox(height: 8),

                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: "Enter your email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter your email";
                      }
                      if (!value.contains("@")) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 15),

                  // PASSWORD
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(13, 13, 18, 1),
                      ),
                    ),
                  ),

                  SizedBox(height: 8),

                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Enter your Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter a valid Password";
                      }
                      if (value.length < 8) {
                        return "Password must be atleast 8 characters";
                      }
                      return null;
                    },
                  ),

                  // FORGOT PASSWORD
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgotPassword(),
                          ),
                        );
                      },
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color.fromRGBO(223, 28, 65, 1),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  // SIGN IN BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isValid
                            ? Colors.green
                            : Color.fromRGBO(223, 225, 231, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          print("Email: ${emailController.text}");
                          print("Password: ${passwordController.text}");
                        }
                      },
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // OR CONTINUE WITH
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: Color.fromRGBO(223, 225, 231, 1),
                          thickness: 1,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          "Or continue with",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color.fromRGBO(129, 136, 152, 1),
                          ),
                        ),
                      ),

                      Expanded(
                        child: Divider(
                          color: Color.fromRGBO(223, 225, 231, 1),
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),

                  // SOCIAL LOGIN BUTTONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // GOOGLE
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color.fromRGBO(223, 225, 231, 1),
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/images/google.png",
                            height: 30,
                            width: 30,
                          ),
                        ),
                      ),

                      SizedBox(width: 20),

                      // APPLE
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color.fromRGBO(223, 225, 231, 1),
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/images/apple.png",
                            height: 30,
                            width: 30,
                          ),
                        ),
                      ),

                      SizedBox(width: 20),

                      // FACEBOOK
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color.fromRGBO(223, 225, 231, 1),
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/images/facebook.png",
                            height: 30,
                            width: 30,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color.fromRGBO(102, 109, 128, 1),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginFocusstate(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign up",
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
        ),
      ),
    );
  }
}
