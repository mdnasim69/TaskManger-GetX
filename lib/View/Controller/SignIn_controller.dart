import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Model/UserModel.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';
import 'package:taskmanager/View/Controller/AuthController.dart';

class SignInController extends GetxController {
  bool Loading = false;
  String? errorMsg;
  bool IsSuccess = false;

  Future<bool> SignIn(Map<String, dynamic> Body) async {
    Loading = true;
    update();
    NetworkResponse response = await NetworkCaller.PostReq(
      Urls.SignInUrl,
      Body,
    );
    if (response.IsSuccess) {
      IsSuccess = true;
      errorMsg = null;
      UserModel userModel = UserModel.fromJson(response.ResponseBody!['data']);
      String token = response.ResponseBody!['token'];
      AuthController.SaveData(token, userModel);
    } else {
      errorMsg = response.errorMsg;
    }
    Loading = false;
    update();
    return IsSuccess;
  }
}
