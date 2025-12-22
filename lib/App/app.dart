import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Controller/Binder.dart';
import 'package:taskmanager/View/Screens/AddNewTask_screen.dart';
import 'package:taskmanager/View/Screens/EmailVerify_screen.dart';
import 'package:taskmanager/View/Screens/Home.dart';
import 'package:taskmanager/View/Screens/OtpVerify_screen.dart';
import 'package:taskmanager/View/Screens/SetPassword_screen.dart';
import 'package:taskmanager/View/Screens/SignIn_screen.dart';
import 'package:taskmanager/View/Screens/SignUp_screen.dart';
import 'package:taskmanager/View/Screens/Splash_screen.dart';
import 'package:taskmanager/View/Screens/UpdateProfile.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding:ControllerBinder(),
      theme: ThemeData(
        inputDecorationTheme: InputDecorationTheme(
          fillColor: Colors.white,
          filled: true,
          contentPadding: EdgeInsets.symmetric(vertical: 3, horizontal: 6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.themeColors1, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.themeColors1, width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.themeColors1, width: 1.5),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.name,
      onGenerateRoute: (RouteSettings setting) {
        late Widget widget;
        if (setting.name == SplashScreen.name) {
          widget = SplashScreen();
        } else if (setting.name == SignInScreen.name) {
          widget = SignInScreen();
        }else if (setting.name == SignupScreen.name) {
          widget = SignupScreen();
        }else if (setting.name == EmailVerifyScreen.name) {
          widget = EmailVerifyScreen();
        }else if (setting.name == OtpVerifyScreen.name) {
          final String email =setting.arguments as String;
          widget = OtpVerifyScreen(email: email,);
        }else if (setting.name == SetPasswordScreen.name) {
          widget = SetPasswordScreen();
        } else if (setting.name == UpdateProfileScreen.name) {
          widget = UpdateProfileScreen();
        }else if (setting.name == Home.name) {
          widget = Home();
        }else if (setting.name == AddNewTaskScreen.name) {
          widget = AddNewTaskScreen();
        }else {
          widget = SizedBox();
        }
        return MaterialPageRoute(
          builder: (context) {
            return widget;
          },
        );
      },
    );
  }
}
