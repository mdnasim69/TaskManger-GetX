import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';

class EmailVerifyController extends GetxController{
  bool Loading =false;
  String? errorMsg;
  bool IsSuccess=false;
  Future<bool> EmailVerify(String email)async{
    Loading=true;
    update();
    NetworkResponse response =await NetworkCaller.GetReq(Urls.EmailVerifyUrl(email));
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