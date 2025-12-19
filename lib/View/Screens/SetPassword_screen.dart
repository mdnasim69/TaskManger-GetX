import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Screens/EmailVerify_screen.dart';
import 'package:taskmanager/View/Screens/SignUp_screen.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';

import '../Widgets/AuthButton.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  static String name = "/SetPasswordScreen";

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final TextEditingController _cPasswordController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SvgBackground(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            alignment: Alignment.center,
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 64),
                    Text(
                      "Set Password:",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 32),
                    Fields(),
                    SizedBox(height: 8),
                    AuthButton(
                      text: 'Confirm',
                      ontap: () {
                        if (_formKey.currentState!.validate()) {}
                      },
                    ),
                    SizedBox(height: 64),
                    BottomWidgets(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget BottomWidgets() {
    return Column(
      children: [
        SizedBox(height: 8),
        RichText(
          text: TextSpan(
            text: "Don't have an account  ",
            style: TextStyle(color: Colors.black, fontSize: 18),
            children: [
              TextSpan(
                text: "SignUp",
                style: TextStyle(color: AppColors.themeColors1, fontSize: 18),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.pushNamed(context, SignupScreen.name);
                  },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget Fields() {
    return Column(
      children: [
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _passwordController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your password';
            } else if (value.length < 6) {
              return "Your password must be at lest 6 character";
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Password'),
        ),
        SizedBox(height: 8),
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _cPasswordController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your confirm password';
            } else if (value!=_passwordController.text) {
              return "Your password must be at lest 6 character";
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Confirm password'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
    _cPasswordController.dispose();
    _passwordController.dispose();
  }
}
