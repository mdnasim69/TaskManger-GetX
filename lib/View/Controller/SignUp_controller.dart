import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';

class SignUpController extends GetxController{
  bool Loading =false;
  String? errorMsg;
  bool IsSuccess=false;
  Future<bool> SignUp(Map<String,dynamic> Body)async{
    Loading=true;
    update();
    NetworkResponse response =await NetworkCaller.PostReq(Urls.SignUpUrl, Body);
    if(response.IsSuccess){
      IsSuccess=true;
      errorMsg=null;
    }else{
      errorMsg=response.errorMsg;
    }
    Loading=false;
    update();
    return IsSuccess;
  }
}