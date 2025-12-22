import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/TaskList_controller.dart';
import 'package:taskmanager/View/Controller/TaskCount_controller.dart';
import '../Widgets/TaskCounter.dart';
import '../Widgets/TaskItem.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  TaskCountController taskCountController=Get.find<TaskCountController>();
  TaskListController newTaskController =Get.find<TaskListController>();
  @override
  void initState() {
   _taskCount();
   _newTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(children: [TaskCountListView(), TaskItemListView()]),
      ),
    );
  }

  Widget TaskItemListView() {
    return Expanded(
      child: GetBuilder<TaskListController>(
        builder: (controller) {
          return Visibility(
            visible:controller.Loading==false,
            replacement: Center(child: CircularProgressIndicator(),),
            child: ListView.builder(
              itemCount: controller.TaskList.length,
              itemBuilder: (context, index) {
                return TaskItem(taskModel:controller.TaskList[index], color: Colors.greenAccent,
                );
              },
            ),
          );
        }
      ),
    );
  }

  Widget TaskCountListView() {
    return SizedBox(
      height: 110,
      child: GetBuilder<TaskCountController>(
        builder: (controller) {
          return Visibility(visible: controller.Loading==false,
            replacement: Center(child: CircularProgressIndicator(),),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.TaskCountList.length,
              itemBuilder: (context, index) {
                return TaskCounter(countModel: controller.TaskCountList[index],);
              },
            ),
          );
        }
      ),
    );
  }
  _taskCount()async{
    bool res =await taskCountController.TaskCount();
  }
  _newTask()async{
    bool res =await newTaskController.Task("New");
  }
}
