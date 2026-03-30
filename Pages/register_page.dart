import 'package:flutter/material.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    const Color coral = Color(0xFFFD5D69);
    const Color pink = Color(0xFFFFC5C8);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text(
                'Sign Up',
                style: TextStyle(
                  color: coral,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 30),
              
              _label("Full name"),
              _field("John Doe", false, pink),
              const SizedBox(height: 15),
              
              _label("Email"),
              _field("example@example.com", false, pink),
              const SizedBox(height: 15),
              
              _label("Password"),
              _field("●●●●●●●●", true, pink),
              const SizedBox(height: 15),
              
              _label("Confirm Password"),
              _field("●●●●●●●●", true, pink),
              
              const SizedBox(height: 30),
              const Text(
                'By continuing, you agree to Terms of Use',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              
              SizedBox(
                width: 194,
                height: 45,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/customTabBar',
                    (route) => false,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: coral,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Sign up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text.rich(
                  TextSpan(
                    text: 'Already have an account?  ',
                    children: [
                      TextSpan(
                        text: 'Log In',
                        style: TextStyle(
                          color: Color(0xFFEB878D),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8, left: 5),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _field(String hint, bool secure, Color bg) {
    return TextField(
      obscureText: secure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: bg,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}