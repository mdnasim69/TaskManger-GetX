import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Model/CountModel.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';

class TaskCountController extends GetxController {
  bool Loading = false;
  String? errorMsg;
  bool IsSuccess = false;
  List<CountModel> TaskCountList = [];

  Future<bool> TaskCount() async {
    Loading = true;
    update();
    NetworkResponse response = await NetworkCaller.GetReq(Urls.TaskCount);
    if (response.IsSuccess) {
      IsSuccess = true;
      errorMsg = null;
      List<CountModel> list = [];
      for (Map<String, dynamic> data in response.ResponseBody!["data"]) {
        list.add(CountModel.formJson(data));
      }
      TaskCountList=list;
    } else {
      errorMsg = response.errorMsg;
    }
    Loading = false;
    update();
    return IsSuccess;
  }
}
