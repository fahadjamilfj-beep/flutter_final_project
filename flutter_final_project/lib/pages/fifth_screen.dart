import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/login_focusstate.dart';
import 'package:flutter_final_project/pages/login_emptystate.dart';

class FifthScreen extends StatelessWidget {
  const FifthScreen({super.key});

  Future<void> signInWithGoogle(BuildContext context) async {
    _showUnavailableSignInMessage(context, 'Google');
  }

  Future<void> signInWithApple(BuildContext context) async {
    _showUnavailableSignInMessage(context, 'Apple');
  }

  Future<void> signInWithFacebook(BuildContext context) async {
    _showUnavailableSignInMessage(context, 'Facebook');
  }

  void _showUnavailableSignInMessage(BuildContext context, String provider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$provider Sign-In is unavailable.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              const Center(
                child: Text(
                  "Get Started",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(13, 13, 18, 1),
                  ),
                ),
              ),

              const Text(
                "Wellcome Let's dive in into account",
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(129, 136, 152, 1),
                ),
              ),

              const SizedBox(height: 40),

              // GOOGLE
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 52,
                  width: 327,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromRGBO(223, 225, 231, 1),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => signInWithGoogle(context),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "assets/images/google.png",
                            height: 24,
                            width: 24,
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            "Sign in with Google",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // APPLE
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 52,
                  width: 327,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromRGBO(223, 225, 231, 1),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => signInWithApple(context),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "assets/images/apple.png",
                            height: 24,
                            width: 24,
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            "Sign in with Apple",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // FACEBOOK
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 52,
                  width: 327,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromRGBO(223, 225, 231, 1),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => signInWithFacebook(context),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "assets/images/facebook.png",
                            width: 24,
                            height: 24,
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            "Sign in with Facebook",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: () {},
                child: const Text(
                  "Or continue with",
                  style: TextStyle(
                    fontSize: 12,
                    color: Color.fromRGBO(129, 136, 152, 1),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // EMAIL
              SizedBox(
                height: 52,
                width: 327,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(16, 130, 68, 1),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginEmptystate(),
                      ),
                    );
                  },
                  child: const Text(
                    "Sign in with Email",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginFocusstate(),
                        ),
                      );
                    },
                    icon: const Text(
                      "Sign up",
                      style: TextStyle(
                        color: Color.fromRGBO(16, 130, 68, 1),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
