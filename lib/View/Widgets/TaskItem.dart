
import 'package:flutter/material.dart';
import 'package:taskmanager/Data/Model/TaskModel.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({
    super.key, required this.taskModel, required this.color,
  });

 final TaskModel taskModel;
 final Color color;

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
            taskModel.title,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
          ),
          subtitle: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                taskModel.description,
                style: TextStyle(overflow: TextOverflow.visible),
              ),
              Text("Date:${taskModel.createDate} ", style: TextStyle(color: Colors.blue)),
              Row(
                children: [
                  Chip(
                    label: Text(taskModel.status),
                    backgroundColor: color,
                    padding: EdgeInsets.symmetric(horizontal: 2, vertical: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  Spacer(),
                  OutlinedButton(
                    onPressed: () {},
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
                  OutlinedButton(
                    onPressed: () {},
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
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
