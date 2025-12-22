import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/TaskCount_controller.dart';
import '../Widgets/TaskCounter.dart';
import '../Widgets/TaskItem.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  @override
   late TaskCountController taskCountController=Get.find<TaskCountController>();
  void initState() {
   _taskCount();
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
      child: ListView.builder(
        itemCount: 12,
        itemBuilder: (context, index) {
          return TaskItem(colors: Colors.greenAccent,
            title: 'my first task',
            description:
                "hello every one , i am nasim , i am a flutter app developer . I have been learning flutter for 1 years ",
            date: '12.12.2025',
            status: 'completed',
          );
        },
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
}
