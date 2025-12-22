import 'package:flutter/material.dart';
import 'package:taskmanager/Utils/ImagePath.dart';
import 'package:taskmanager/View/Controller/AuthController.dart';
import 'package:taskmanager/View/Screens/Home.dart';
import 'package:taskmanager/View/Screens/SignIn_screen.dart';

class SplashScreen extends StatefulWidget {
  static String name = 'splash_screen';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    moveToNextScreen();
    super.initState();
  }

  moveToNextScreen() async {
    await Future.delayed(Duration(seconds: 3));
   //
    if (await AuthController.IsLogin()) {
      Navigator.pushNamedAndRemoveUntil(context, Home.name, (v) {
        return false;
      });
    } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        SignInScreen.name,
        (predicate) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: SizedBox()),
            Image.asset(ImagePath.logo),
            Text(
              "Task Manager",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: 22,
              ),
            ),
            Expanded(child: SizedBox()),
            CircularProgressIndicator(),
            SizedBox(height: 32),
            Text(
              "version 1.0.1",
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
