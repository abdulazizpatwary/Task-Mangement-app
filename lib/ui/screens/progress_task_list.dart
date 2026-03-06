import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/models/task_list_by_status_model.dart';
import 'package:task_manager_app_practice/data/models/task_list_model.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

import '../../data/urls/urls.dart';
import '../widgets/task_item.dart';
import '../widgets/tm_app_bar.dart';

class ProgressTaskList extends StatefulWidget {
  const ProgressTaskList({super.key});

  @override
  State<ProgressTaskList> createState() => _ProgressTaskListState();
}

class _ProgressTaskListState extends State<ProgressTaskList> {
  bool _progressTaskListIndicator=false;
  TaskListByStatusModel? _taskListByStatusModel;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getProgressTaskListByStatus();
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
  Future<void>_getProgressTaskListByStatus()async{
    _progressTaskListIndicator = true;
    setState(() {
    });
    NetWorkResponse response = await NetworkCaller.getRequest(url: Urls.taskListByStatusUrl('Progress'));
    _progressTaskListIndicator = false;
    setState(() {

    });
    if(response.isSuccess){
      _taskListByStatusModel = TaskListByStatusModel.fromJson(response.body!);
    }else{
      snackBarMessage(context, response.errorMsg);
    }
  }

  Widget _taskitembuilder() {
    return Visibility(
      visible: _progressTaskListIndicator==false,
      replacement: CenteredCircularProgressIndicator(),
      child: ListView.builder(

          itemCount: _taskListByStatusModel?.data?.length??0,
          itemBuilder: (context, index) {
            TaskListModel model= _taskListByStatusModel!.data![index];
            return TaskItem(model: model,color: Colors.pinkAccent,onDelete: (){
              setState(() {
                _taskListByStatusModel!.data!.removeAt(index);
              });
            },changeStatus: (String status){
              if(status !='Progress')
              {
                _taskListByStatusModel!.data!.removeAt(index);
              }
              setState(() {

              });

            },);
          }),
    );
  }


}
