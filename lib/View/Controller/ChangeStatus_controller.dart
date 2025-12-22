import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Model/CountModel.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';

class ChangeStastusController extends GetxController {
  bool Loading = false;
  String? errorMsg;
  bool IsSuccess = false;

  Future<bool> ChangeStatus(String id,String newStatus)async{
    Loading = true;
    update();
    NetworkResponse response = await NetworkCaller.GetReq(Urls.ChangeStatusUrl(id, newStatus));
    if (response.IsSuccess) {
      IsSuccess = true;
      errorMsg = null;
    } else {
      errorMsg = response.errorMsg;
    }
    Loading = false;
    update();
    return IsSuccess;
  }
}
