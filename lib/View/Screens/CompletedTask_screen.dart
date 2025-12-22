import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/TaskList_controller.dart';

import '../Widgets/TaskItem.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  @override
  void initState() {
    _completedTask();
    super.initState();
  }

  TaskListController newTaskController = Get.find<TaskListController>();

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
            visible:controller.Loading==false,
            replacement: Center(child: CircularProgressIndicator(),),
            child: ListView.builder(
              itemCount: controller.TaskList.length,
              itemBuilder: (context, index) {
                return TaskItem(
                  color: Colors.yellow,
                  taskModel: controller.TaskList[index],
                );
              },
            ),
          );
        },
      ),
    );
  }

  _completedTask() async {
    bool res = await newTaskController.Task("Completed");
  }
}
