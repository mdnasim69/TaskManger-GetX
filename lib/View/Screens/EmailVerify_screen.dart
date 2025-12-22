import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Controller/EmailVerify_controller.dart';
import 'package:taskmanager/View/Screens/OtpVerify_screen.dart';
import 'package:taskmanager/View/Screens/SignUp_screen.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';
import 'package:taskmanager/View/Widgets/Message.dart';

import '../Widgets/AuthButton.dart';

class EmailVerifyScreen extends StatefulWidget {
  const EmailVerifyScreen({super.key});

  static String name = "/emailVerifyScreen";

  @override
  State<EmailVerifyScreen> createState() => _EmailVerifyScreenState();
}

class _EmailVerifyScreenState extends State<EmailVerifyScreen> {
  EmailVerifyController emailVerifyController =
      Get.find<EmailVerifyController>();

  final TextEditingController _emailController = TextEditingController();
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
                      "Your email address :",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "A 6 digit verification code will be send to your email :",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 32),
                    Fields(),
                    SizedBox(height: 8),
                    GetBuilder<EmailVerifyController>(
                      builder: (controller) {
                        return Visibility(
                          visible:controller.Loading==false,
                          replacement: Center(child: CircularProgressIndicator(),),
                          child: AuthButton(
                            text: 'Next',
                            ontap: () {
                              if (_formKey.currentState!.validate()) {
                                _emailVerify();
                              }
                            },
                          ),
                        );
                      }
                    ),
                    SizedBox(height: 64),
                    BottomWidgets(context),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget BottomWidgets(BuildContext context) {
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
      ],
    );
  }

  _emailVerify() async {
    bool response = await emailVerifyController.EmailVerify(
      _emailController.text.trim(),
    );
    if(response){
      Navigator.pushNamed(context, OtpVerifyScreen.name,arguments:_emailController.text.trim());
    }else{
      ShowMessage(context, emailVerifyController.errorMsg.toString(),true);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
  }
}
