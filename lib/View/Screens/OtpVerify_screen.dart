import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Controller/OtpVerify_controller.dart';
import 'package:taskmanager/View/Screens/SetPassword_screen.dart';
import 'package:taskmanager/View/Screens/SignUp_screen.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';
import 'package:taskmanager/View/Widgets/Message.dart';

import '../Widgets/AuthButton.dart';

class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({super.key, required this.email});

  final String email;
  static String name = "/OtpVerifyScreen";

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  OtpVerifyController otpVerifyController = Get.find<OtpVerifyController>();
  final TextEditingController _otpController = TextEditingController();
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
                      "Enter your OTP :",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "A 6 digit verification has been sent to your email ",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 32),
                    Fields(),
                    SizedBox(height: 8),
                    GetBuilder<OtpVerifyController>(
                      builder: (controller) {
                        return Visibility(
                          visible: controller.Loading == false,
                          replacement: Center(
                            child: CircularProgressIndicator(),
                          ),
                          child: AuthButton(
                            text: 'Next',
                            ontap: () {
                              if (_formKey.currentState!.validate()) {
                                _OtpVerify();
                              }
                            },
                          ),
                        );
                      },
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: PinCodeTextField(
            length: 6,
            obscureText: false,
            animationType: AnimationType.fade,
            keyboardType: TextInputType.text,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(16),
              fieldHeight: 50,
              fieldWidth: 45,
              activeFillColor: Colors.white,
              inactiveFillColor: Colors.white,
              selectedFillColor: Colors.white,
              selectedColor: Colors.blue,
              inactiveColor: Colors.grey,
              activeColor: Colors.green,
              errorBorderColor: Colors.red,
            ),
            animationDuration: const Duration(milliseconds: 300),
            backgroundColor: Colors.transparent,
            enableActiveFill: true,
            controller: _otpController,
            onCompleted: (v) {
              print("Completed");
            },
            appContext: context,
          ),
        ),
        SizedBox(height: 8),
      ],
    );
  }

  _OtpVerify() async {
    bool response = await otpVerifyController.OtpVerify(
      widget.email,
      _otpController.text,
    );
    if (response) {
      ShowMessage(context, "sent", );
      Navigator.pushNamed(context, SetPasswordScreen.name);
    } else {
      ShowMessage(context, otpVerifyController.errorMsg.toString(), true);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _otpController.dispose();
  }
}
