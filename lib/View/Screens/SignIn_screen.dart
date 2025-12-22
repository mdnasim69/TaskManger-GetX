import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Controller/SignIn_controller.dart';
import 'package:taskmanager/View/Screens/EmailVerify_screen.dart';
import 'package:taskmanager/View/Screens/Home.dart';
import 'package:taskmanager/View/Screens/SignUp_screen.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';
import 'package:taskmanager/View/Widgets/Message.dart';

import '../Widgets/AuthButton.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static String name = "/signInScreen";

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  SignInController signInController = Get.find<SignInController>();

  final TextEditingController _emailController = TextEditingController();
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
                      "Get Started With :",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 32),
                    Fields(),
                    SizedBox(height: 8),
                    GetBuilder<SignInController>(
                      builder: (controller) {
                        return Visibility(
                          visible:controller.Loading==false,
                          replacement:Center(child: CircularProgressIndicator(),),
                          child: AuthButton(
                            text: 'SignIn',
                            ontap: () {
                              if (_formKey.currentState!.validate()) {
                                _SignIn();
                              }
                            },
                          ),
                        );
                      }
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
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, EmailVerifyScreen.name);
          },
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
          controller: _emailController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your email';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Email'),
        ),
        SizedBox(height: 8),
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
          decoration: InputDecoration(hintText:'Password'),
        ),
      ],
    );
  }

  _SignIn() async {
    Map<String, dynamic> Body = {
      "email": _emailController.text.trim(),
      "password": _passwordController.text.trim(),
    };
    bool response = await signInController.SignIn(Body);
    if (response) {
      ShowMessage(context, "Login successful");
      Navigator.pushNamedAndRemoveUntil(context, Home.name, (predicate)=>false);
    } else {
      ShowMessage(context, signInController.errorMsg.toString());
    }
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }
}
