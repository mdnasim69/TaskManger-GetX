import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/View/Controller/AddNewTask_controller.dart';
import 'package:taskmanager/View/Widgets/AuthButton.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';
import 'package:taskmanager/View/Widgets/Message.dart';
import 'package:taskmanager/View/Widgets/TM_AppBar.dart';

class AddNewTaskScreen extends StatefulWidget {
  static String name = '/addNewTask';

  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  AddNewTaskController addNewTaskController = Get.find<AddNewTaskController>();
  TextEditingController _titleController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_AppBar(),
      body: SvgBackground(
        child: Container(
          alignment: Alignment.center,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Add New Task",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontSize: 22,
                    ),
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _titleController,
                    decoration: InputDecoration(hintText: 'Title'),
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 6,
                    decoration: InputDecoration(hintText: 'Description'),
                  ),
                  SizedBox(height: 8),
                  GetBuilder<AddNewTaskController>(
                    builder: (context) {
                      return Visibility(
                        visible:addNewTaskController.Loading==false,
                        replacement: Center(child: CircularProgressIndicator(),),
                        child: AuthButton(
                          text: 'Add',
                          ontap: () {
                            _addNew();
                          },
                        ),
                      );
                    }
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _addNew() async {
    Map<String, dynamic> Body = {
      "title": _titleController.text.trim(),
      "description": _descriptionController.text.trim(),
      "status": "New",
    };
    bool res = await addNewTaskController.AddNewTask(Body);
    if (res) {
      ShowMessage(context, "Added");
      _titleController.clear();
      _descriptionController.clear();
    } else {
      ShowMessage(context, addNewTaskController.errorMsg.toString(), true);
    }

  }
}
