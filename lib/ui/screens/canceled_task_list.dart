import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/models/task_list_by_status_model.dart';
import 'package:task_manager_app_practice/data/models/task_list_model.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/data/urls/urls.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

import '../widgets/task_item.dart';
import '../widgets/tm_app_bar.dart';

class CancelledTaskList extends StatefulWidget {
  const CancelledTaskList({super.key});

  @override
  State<CancelledTaskList> createState() => _CancelledTaskListState();
}

class _CancelledTaskListState extends State<CancelledTaskList> {
  bool _cancelTaskProgressIndicator=false;
  TaskListByStatusModel? taskListByStatusModel;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getCanceledTaskList();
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
  Future<void>_getCanceledTaskList()async{
    _cancelTaskProgressIndicator=true;
    setState(() {});
    NetWorkResponse response = await NetworkCaller.getRequest(url: Urls.taskListByStatusUrl('Canceled'));
    _cancelTaskProgressIndicator=false;
    if(response.isSuccess){
      taskListByStatusModel = TaskListByStatusModel.fromJson(response.body!);
      setState(() {
      });
    }else{
      snackBarMessage(context, response.errorMsg);
    }

  }

  Widget _taskitembuilder() {
    return Visibility(
      visible: _cancelTaskProgressIndicator==false,
      replacement: CenteredCircularProgressIndicator(),
      child: ListView.builder(
          itemCount: taskListByStatusModel?.data?.length??0,
          itemBuilder: (context, index) {
            TaskListModel model = taskListByStatusModel!.data![index];
            return TaskItem(model: model,color: Colors.red,onDelete: (){
              setState(() {
                taskListByStatusModel!.data!.removeAt(index);
              });
            },changeStatus: (String status){
              if(status !='Canceled')
                {
                  taskListByStatusModel!.data!.removeAt(index);
                }
              setState(() {

              });


            },);
          }),
    );
  }


}
