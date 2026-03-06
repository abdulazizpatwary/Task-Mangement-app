import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/models/task_list_by_status_model.dart';
import 'package:task_manager_app_practice/data/models/task_list_model.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/data/urls/urls.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

import '../widgets/task_item.dart';
import '../widgets/tm_app_bar.dart';

class CompletedTaskList extends StatefulWidget {
  const CompletedTaskList({super.key});

  @override
  State<CompletedTaskList> createState() => _CompletedTaskListState();
}

class _CompletedTaskListState extends State<CompletedTaskList> {
  bool _completedTaskListProgressIndicator=false;
  TaskListByStatusModel? _taskListByStatusModel;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCompletedTaskList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: _taskitembuilder(),
        ),
      ),
    );
  }
  Future<void>getCompletedTaskList()async{
    _completedTaskListProgressIndicator = true;
    setState(() {});
    NetWorkResponse response  = await NetworkCaller.getRequest(url: Urls.taskListByStatusUrl('Completed'));
    _completedTaskListProgressIndicator = false;
    setState(() {
    });
    if(response.isSuccess){
      _taskListByStatusModel = TaskListByStatusModel.fromJson(response.body!);

    }
    else{
      snackBarMessage(context, response.errorMsg);
      setState(() {});
    }

  }

  Widget _taskitembuilder() {
    return ListView.builder(

        itemCount: _taskListByStatusModel?.data?.length??0,
        itemBuilder: (context, index) {
          TaskListModel model = _taskListByStatusModel!.data![index];
          return TaskItem(model: model,color: Colors.green,onDelete: (){
            setState(() {
              _taskListByStatusModel!.data!.removeAt(index);
            });
          },
            changeStatus: (String status){
              if(status !='Completed')
              {
                _taskListByStatusModel!.data!.removeAt(index);
              }
              setState(() {

              });

            },);
        });
  }


}
