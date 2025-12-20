import 'package:flutter/material.dart';

import '../Widgets/TaskItem.dart';

class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _CancelledTaskScreenState();
}

class _CancelledTaskScreenState extends State<CancelledTaskScreen> {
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
            colors: Colors.redAccent,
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
