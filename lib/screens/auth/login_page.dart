import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:food_prime_app/screens/auth/sign_up_page.dart';
import '../../theme/style.dart';
import '../../widgets/button_container_widget.dart';
import '../../widgets/form_container_widget.dart';
import '../premium/premium_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _rememberMeCheckValue = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ✅ allows the screen to resize when keyboard appears
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 40,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20, // ✅ adds padding equal to keyboard height
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 100),
              const Text(
                "Log In",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              const FormContainerWidget(hintText: "Email or Username"),
              const SizedBox(height: 20),
              const FormContainerWidget(hintText: "Password"),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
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
                      const Text(
                        "Remember me",
                        style: TextStyle(fontSize: 15,),
                      ),
                    ],
                  ),
                  const Text(
                    "Forget Password",
                    style: TextStyle(
                      color: primaryColorED6E1B,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ButtonContainerWidget(
                title: "Log In",
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PremiumScreen(),
                    ),
                        (route) => false,
                  );
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(height: 1, color: Colors.black),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                    child: Text("or"),
                  ),
                  Expanded(
                    child: Container(height: 1, color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _optionSignIn(
                    color: redColor,
                    iconData: FontAwesomeIcons.google,
                  ),
                  _optionSignIn(
                    color: Colors.blue[900]!,
                    iconData: FontAwesomeIcons.facebook,
                  ),
                  _optionSignIn(
                    color: Colors.blue[600]!,
                    iconData: FontAwesomeIcons.linkedin,
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(fontSize: 15),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpPage()),
                            (route) => false,
                      );
                    },
                    child: const Text(
                      "Create account",
                      style: TextStyle(fontSize: 15, color: primaryColorED6E1B),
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

  Widget _optionSignIn({required IconData iconData, required Color color}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color,
      ),
      child: Center(child: Icon(iconData, color: whiteColor)),
    );
  }
}
