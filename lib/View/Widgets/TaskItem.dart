import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/Data/Model/TaskModel.dart';
import 'package:taskmanager/View/Controller/ChangeStatus_controller.dart';
import 'package:taskmanager/View/Controller/DeleteTask_controller.dart';
import 'package:taskmanager/View/Controller/TaskList_controller.dart';
import 'package:taskmanager/View/Widgets/Message.dart';

class TaskItem extends StatefulWidget {
  const TaskItem({super.key, required this.taskModel, required this.color});

  final TaskModel taskModel;
  final Color color;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  String Status = '';
  DeleteTaskController deleteTaskController = Get.find<DeleteTaskController>();
  ChangeStastusController changeStastusController =
      Get.find<ChangeStastusController>();
  TaskListController taskListController = Get.find<TaskListController>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        padding: EdgeInsets.all(4),

        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            widget.taskModel.title,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
          ),
          subtitle: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.taskModel.description,
                style: TextStyle(overflow: TextOverflow.visible),
              ),
              Text(
                "Date:${widget.taskModel.createDate} ",
                style: TextStyle(color: Colors.blue),
              ),
              Row(
                children: [
                  Chip(
                    label: Text(widget.taskModel.status),
                    backgroundColor: widget.color,
                    padding: EdgeInsets.symmetric(horizontal: 2, vertical: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  Spacer(),
                  OutlinedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return Container(
                            height: 320,
                            padding: EdgeInsets.all(16),
                            child: StatefulBuilder(
                              builder: (context, setState) => Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  RadioListTile(
                                    value: 'New',
                                    title: Text(
                                      'New',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                    groupValue: Status,
                                    onChanged: (value) {
                                      Status = value!;
                                      setState(() {});
                                    },
                                  ),
                                  RadioListTile(
                                    value: 'Progress',
                                    title: Text(
                                      'Progress',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                    groupValue: Status,
                                    onChanged: (value) {
                                      Status = value!;
                                      setState(() {});
                                    },
                                  ),
                                  RadioListTile(
                                    value: 'Completed',
                                    title: Text(
                                      'Completed',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                    groupValue: Status,
                                    onChanged: (value) {
                                      Status = value!;
                                      setState(() {});
                                    },
                                  ),
                                  RadioListTile(
                                    value: 'Cancelled',
                                    title: Text(
                                      'Cancelled',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                    groupValue: Status,
                                    onChanged: (value) {
                                      Status = value!;
                                      setState(() {});
                                    },
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      _changeStatus();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.amber,
                                    ),
                                    child: Text('Change'),
                                  ),
                                  SizedBox(height: 8),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      // Zero padding
                      minimumSize: Size(40, 32),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: Icon(
                      Icons.edit_calendar_outlined,
                      color: Colors.green,
                      size: 26,
                    ),
                  ),
                  SizedBox(width: 4),
                  GetBuilder<DeleteTaskController>(
                    builder: (controller) {
                      return OutlinedButton(
                        onPressed: () {
                          _delete();
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          // Zero padding
                          minimumSize: Size(40, 32),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                          size: 26,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _delete() async {
    bool res = await deleteTaskController.DeleteTask(widget.taskModel.id);
    if (res) {
      ShowMessage(context, "Deleted");
      taskListController.Task(widget.taskModel.status);
    } else {
      ShowMessage(context, deleteTaskController.errorMsg.toString(), true);
    }
  }

  _changeStatus() async {
    bool res = await changeStastusController.ChangeStatus(
      widget.taskModel.id,
      Status,
    );
    if (res) {
      ShowMessage(context, "Changed");
      taskListController.Task(widget.taskModel.status);
    } else {
      ShowMessage(context, deleteTaskController.errorMsg.toString(), true);
    }
  }
}
