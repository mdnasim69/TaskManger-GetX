import 'package:flutter/material.dart';

import '../Widgets/TaskItem.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {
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
      child: ListView.builder(
        itemCount: 12,
        itemBuilder: (context, index) {
          return TaskItem(
            colors: Colors.blue,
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
}
