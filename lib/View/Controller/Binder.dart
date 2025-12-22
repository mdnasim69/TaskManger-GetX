import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/EmailVerify_controller.dart';
import 'package:taskmanager/View/Controller/OtpVerify_controller.dart';
import 'package:taskmanager/View/Controller/SignIn_controller.dart';
import 'package:taskmanager/View/Controller/SignUp_controller.dart';
import 'package:taskmanager/View/Controller/TaskCount_controller.dart';

class ControllerBinder extends Bindings{
  @override
  void dependencies() {
    Get.put(SignUpController());
    Get.put(SignInController());
    Get.lazyPut(()=>EmailVerifyController());
    Get.lazyPut(()=>OtpVerifyController());
    Get.put(TaskCountController());
  }

}