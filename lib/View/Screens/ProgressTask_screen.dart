import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/TaskCount_controller.dart';
import 'package:taskmanager/View/Controller/TaskList_controller.dart';

import '../Widgets/TaskItem.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {
  @override
  void initState() {
    _progressTask();
    super.initState();
  }

  TaskListController taskListController = Get.find<TaskListController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(children: [TaskItemListView()]),
      ),
    );
  }

  Widget TaskItemListView() {
    return Expanded(
      child: GetBuilder<TaskListController>(
        builder: (controller) {
          return Visibility(
            visible: controller.Loading == false,
            replacement: Center(child: CircularProgressIndicator()),
            child: ListView.builder(
              itemCount: controller.TaskList.length,
              itemBuilder: (context, index) {
                return TaskItem(
                  color: Colors.blue,
                  taskModel: controller.TaskList[index],
                );
              },
            ),
          );
        },
      ),
    );
  }

  _progressTask() async {
    bool res = await taskListController.Task("Progress");
  }
}
