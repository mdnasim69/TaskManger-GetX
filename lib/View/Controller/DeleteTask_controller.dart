import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Model/CountModel.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';

class DeleteTaskController extends GetxController {
  bool Loading = false;
  String? errorMsg;
  bool IsSuccess = false;

  Future<bool> DeleteTask(String id)async{
    Loading = true;
    update();
    NetworkResponse response = await NetworkCaller.GetReq(Urls.DeleteTaskUrl(id));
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
