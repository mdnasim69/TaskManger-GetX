import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Screens/SignUp_screen.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';

import '../Widgets/AuthButton.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  static String name = "/signInScreen";

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SvgBackground(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            alignment: Alignment.center,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 64),
                  Text(
                    "Get Started With :",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 32),
                  TextFormField(decoration: InputDecoration(hintText: 'Email')),
                  SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(hintText: 'Password'),
                  ),
                  SizedBox(height: 8),
                  AuthButton(text: 'SignIn'),
                  SizedBox(height: 64),
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Forget password',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          text: "Don't have an account  ",
                          style: TextStyle(color: Colors.black, fontSize: 18),
                          children: [
                            TextSpan(
                              text: "SignUp",
                              style: TextStyle(
                                color: AppColors.themeColors1,
                                fontSize: 18,
                              ),
                              recognizer: TapGestureRecognizer()..onTap = () {
                                Navigator.pushNamed(context, SignupScreen.name);
                              },
                            ),
                          ],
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
