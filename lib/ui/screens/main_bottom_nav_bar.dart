import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/ui/screens/add_new_task.dart';
import 'package:task_manager_app_practice/ui/screens/progress_task_list.dart';
import 'package:task_manager_app_practice/ui/utils/app_theme.dart';
import 'canceled_task_list.dart';
import 'completed_task.dart';
import 'new_task_list_screen.dart';

class MainBottomNavBar extends StatefulWidget {
  const MainBottomNavBar({super.key});
  static const String name='/main-bottom-nav-bar';

  @override
  State<MainBottomNavBar> createState() => _MainBottomNavBarState();
}

class _MainBottomNavBarState extends State<MainBottomNavBar> {
  int selectedIndex=0;
  final List<Widget> screenList=[
    NewTaskListScreen(),
    CompletedTaskList(),
    CancelledTaskList(),
    ProgressTaskList(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screenList[selectedIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppThemeTM.appTheme,
        foregroundColor: Colors.white,

        shape: const CircleBorder(),
        onPressed: (){
          Navigator.pushNamed(context, AddNewTask.name);
        },child: Icon(Icons.add),),
      bottomNavigationBar: _navigationScreens(),
    );
  }

  Widget _navigationScreens() {
    return NavigationBar(
      elevation: 0,
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index){
        selectedIndex=index;
        setState(() {});
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.task), label: 'New Task'),
          NavigationDestination(icon: Icon(Icons.done), label: 'Completed'),
          NavigationDestination(icon: Icon(Icons.cancel_outlined),label:'Cancel'),
          NavigationDestination(icon: Icon(Icons.refresh), label: 'Progress'),

    ]);
  }
}
