import 'package:flutter/material.dart';
import 'package:taskmanager/View/Screens/AddNewTask_screen.dart';
import 'package:taskmanager/View/Screens/CancelledTask_screen.dart';
import 'package:taskmanager/View/Screens/CompletedTask_screen.dart';
import 'package:taskmanager/View/Screens/NewTask_screen.dart';
import 'package:taskmanager/View/Screens/ProgressTask_screen.dart';
import '../Widgets/TM_AppBar.dart';

class Home extends StatefulWidget {
  static String name = "/home";

  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;
  List<Widget> screens = [
    NewTaskScreen(),
    CompletedTaskScreen(),
    CancelledTaskScreen(),
    ProgressTaskScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_AppBar(),
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        height: 58,
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index) {
          selectedIndex = index;
          setState(() {});
        },
        indicatorColor: Colors.greenAccent,
        backgroundColor: Colors.greenAccent.shade100,
        destinations: [
          NavigationDestination(icon: Icon(Icons.newspaper), label: "New"),
          NavigationDestination(icon: Icon(Icons.done_all), label: "Completed"),
          NavigationDestination(
            icon: Icon(Icons.cancel_presentation),
            label: "Cancelled",
          ),
          NavigationDestination(
            icon: Icon(Icons.all_inclusive_sharp),
            label: "Progress",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow,
        onPressed: () {
          Navigator.pushNamed(context, AddNewTaskScreen.name);
        },child:Icon(Icons.add),
      ),
    );
  }
}
