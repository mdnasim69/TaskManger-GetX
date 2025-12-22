import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';

class OtpVerifyController extends GetxController{
  bool Loading =false;
  String? errorMsg;
  bool IsSuccess=false;
  Future<bool> OtpVerify(String email,String otp)async{
    Loading=true;
    update();
    NetworkResponse response =await NetworkCaller.GetReq(Urls.OtpVerifyUrl(otp, email));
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