import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/AddNewTask_controller.dart';
import 'package:taskmanager/View/Controller/ChangeStatus_controller.dart';
import 'package:taskmanager/View/Controller/DeleteTask_controller.dart';
import 'package:taskmanager/View/Controller/EmailVerify_controller.dart';
import 'package:taskmanager/View/Controller/OtpVerify_controller.dart';
import 'package:taskmanager/View/Controller/SignIn_controller.dart';
import 'package:taskmanager/View/Controller/SignUp_controller.dart';
import 'package:taskmanager/View/Controller/TaskCount_controller.dart';

import '../View/Controller/TaskList_controller.dart';

class ControllerBinder extends Bindings{
  @override
  void dependencies() {
    Get.put(SignUpController());
    Get.put(SignInController());
    Get.lazyPut(()=>EmailVerifyController());
    Get.lazyPut(()=>OtpVerifyController());
    Get.put(TaskCountController());
    Get.put(TaskListController());
    Get.lazyPut(()=>AddNewTaskController());
    Get.lazyPut(()=>DeleteTaskController());
    Get.lazyPut(()=>ChangeStastusController());
  }
}