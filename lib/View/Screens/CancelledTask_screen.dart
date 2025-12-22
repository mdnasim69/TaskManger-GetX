import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/TaskList_controller.dart';

import '../Widgets/TaskItem.dart';

class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _CancelledTaskScreenState();
}

class _CancelledTaskScreenState extends State<CancelledTaskScreen> {

  @override
  void initState() {
    _cancelledTask();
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
                  color: Colors.red,
                  taskModel: controller.TaskList[index],
                );
              },
            ),
          );
        },
      ),
    );
  }

  _cancelledTask() async {
    bool res = await taskListController.Task("Cancelled");
  }
}
