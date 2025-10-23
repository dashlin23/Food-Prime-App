import 'package:flutter/material.dart';

import '../../theme/style.dart';
import '../../widgets/button_container_widget.dart';
import '../../widgets/form_container_widget.dart';
import '../premium/premium_screen.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  bool _rememberMeCheckValue = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ✅ allows layout to adjust when keyboard opens
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 100),
                const Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                const FormContainerWidget(hintText: "Username"),
                const SizedBox(height: 20),
                const FormContainerWidget(hintText: "Email"),
                const SizedBox(height: 20),
                const FormContainerWidget(hintText: "Password"),
                const SizedBox(height: 20),
                const FormContainerWidget(hintText: "Phone number"),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Checkbox(
                      value: _rememberMeCheckValue,
                      onChanged: (value) {
                        setState(() {
                          _rememberMeCheckValue = value!;
                        });
                      },
                      activeColor: primaryColorED6E1B, // ✅ changes check color when selected
                    ),
                    Expanded(
                      child: RichText(
                        maxLines: 2,
                        text: const TextSpan(
                          text: "By signing up you accept the ",
                          style: TextStyle(color: Colors.black),
                          children: [
                            TextSpan(
                              text: "Terms of Service ",
                              style: TextStyle(color: primaryColorED6E1B),
                            ),
                            TextSpan(
                              text: "and ",
                              style: TextStyle(color: Colors.black),
                            ),
                            TextSpan(
                              text: "Privacy Policy",
                              style: TextStyle(color: primaryColorED6E1B),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 30),
                ButtonContainerWidget(
                  title: "Sign Up",
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const PremiumScreen()),
                          (route) => false,
                    );
                  },
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(fontSize: 15),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                              (route) => false,
                        );
                      },
                      child: const Text(
                        "Log In",
                        style: TextStyle(fontSize: 15, color: primaryColorED6E1B),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );

  }
}
