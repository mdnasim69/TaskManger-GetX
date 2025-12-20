import 'package:flutter/material.dart';
import 'package:taskmanager/View/Widgets/AuthButton.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';
import 'package:taskmanager/View/Widgets/TM_AppBar.dart';

class AddNewTaskScreen extends StatefulWidget {
  static String name = '/addNewTask';

  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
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
                  TextFormField(decoration: InputDecoration(
                      hintText: 'Title'
                  ),),
                  SizedBox(height: 8),
                  TextFormField(
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: 'Description'
                    ),
                  ),
                  SizedBox(height: 8),
                  AuthButton(text: 'Add', ontap: () {}),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
