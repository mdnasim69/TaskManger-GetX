import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Controller/SignUp_controller.dart';
import 'package:taskmanager/View/Screens/SignIn_screen.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';
import 'package:taskmanager/View/Widgets/Message.dart';

import '../Widgets/AuthButton.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  static String name = "/signUpScreen";

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  SignUpController signUpController=Get.find<SignUpController>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Body(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 64),
              Text(
                "Registration :",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 32),
              Fields(),
              SizedBox(height: 8),
              GetBuilder<SignUpController>(
                builder: (controller) {
                  return Visibility(
                    visible:controller.Loading==false,
                    replacement:CircularProgressIndicator(),
                    child: AuthButton(
                      text: 'SignIn',
                      ontap: () {
                        if (_formKey.currentState!.validate()) {
                        _SignUP();
                        }
                      },
                    ),
                  );
                }
              ),
              SizedBox(height: 64),

              SizedBox(height: 8),
              RichText(
                text: TextSpan(
                  text: "Already have an account  ",
                  style: TextStyle(color: Colors.black, fontSize: 18),
                  children: [
                    TextSpan(
                      text: "SignIn",
                      style: TextStyle(
                        color: AppColors.themeColors1,
                        fontSize: 18,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            SignInScreen.name,
                            (predicate) => false,
                          );
                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget Fields() {
    return Column(
      children: [
        TextFormField(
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
          controller: _firstNameController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your first name';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'First Name'),
        ),
        SizedBox(height: 8),
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _lastNameController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your last name';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Last Name'),
        ),
        SizedBox(height: 8),
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _mobileController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your mobile number';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Mobile'),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: _passwordController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your password';
            }
            if (value.length < 6) {
              return 'your password must be at lest 6 character';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Password'),
        ),
      ],
    );
  }

  Widget Body({required Widget child}) {
    return SvgBackground(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          alignment: Alignment.center,
          child: SingleChildScrollView(child: child),
        ),
      ),
    );
  }



  _SignUP()async{
    Map<String,dynamic> Body ={
      "email":_emailController.text.trim(),
      "firstName":_firstNameController.text.trim(),
      "lastName":_lastNameController.text.trim(),
      "mobile":_mobileController.text.trim(),
      "password":_passwordController.text
    };
    bool response =await signUpController.SignUp(Body);
    if(response){
      ShowMessage(context, "SignUp success",);
      Navigator.pushNamed(context, SignInScreen.name);
    }else{
      ShowMessage(context, signUpController.errorMsg.toString(),true);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
  }
}
