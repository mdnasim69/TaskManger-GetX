import 'package:get/get.dart';
import 'package:taskmanager/App/Urls.dart';
import 'package:taskmanager/Data/Model/TaskModel.dart';
import 'package:taskmanager/Data/Services/NetworkCaller.dart';

class TaskListController extends GetxController {
  bool Loading = false;
  String? errorMsg;
  bool IsSuccess = false;
  List<TaskModel> TaskList = [];

  Future<bool> Task(String status) async {
    Loading = true;
    update();
    NetworkResponse response = await NetworkCaller.GetReq(Urls.TaskListStatusUrl(status));
    if (response.IsSuccess) {
      IsSuccess = true;
      errorMsg = null;
      List<TaskModel> list = [];
      for (Map<String, dynamic> data in response.ResponseBody!["data"]) {
        list.add(TaskModel.formJson(data));
      }
      TaskList=list;
    } else {
      errorMsg = response.errorMsg;
    }
    Loading = false;
    update();
    return IsSuccess;
  }
}
