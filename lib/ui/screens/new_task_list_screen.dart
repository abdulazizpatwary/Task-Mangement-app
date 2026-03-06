import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/models/task_count_by_status_model.dart';
import 'package:task_manager_app_practice/data/models/task_count_model.dart';
import 'package:task_manager_app_practice/data/models/task_list_by_status_model.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/data/urls/urls.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

import '../../data/models/task_list_model.dart';
import '../widgets/task_item.dart';
import '../widgets/task_status_summary_counter_widget.dart';
import '../widgets/tm_app_bar.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});

  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  bool _getTaskCountByStatusProgress=false;
  bool _getTaskListByStatusProgress=false;
  TaskStatusCountModel? taskCountByStatusModel;
  TaskListByStatusModel? taskListByStatusModel;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getTaskCountByStatus();
    _getTaskListByStatus();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Visibility(
                visible: _getTaskCountByStatusProgress==false,
                  replacement: const CenteredCircularProgressIndicator(),
                  child: _buildCardItem()),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _taskitembuilder(),
              ),
            ],
          ),
        ),
      ),
    );
  }
Future<void>_getTaskCountByStatus()async{
    _getTaskCountByStatusProgress=true;
    setState(() {

    });
    NetWorkResponse response = await NetworkCaller.getRequest(url: Urls.taskCountStatus);
    if(response.isSuccess){
      final decodedData=response.body!['data'];
      taskCountByStatusModel = TaskStatusCountModel.fromJson(response.body!);
    }
    else{
      snackBarMessage(context, response.errorMsg);
    }
    _getTaskCountByStatusProgress=false;
    setState(() {

    });
}


  Widget _taskitembuilder() {
    return Visibility(
      visible: _getTaskListByStatusProgress==false,
      replacement: CenteredCircularProgressIndicator(),
      child: ListView.builder(

                primary: false,
                shrinkWrap: true,
                itemCount: taskListByStatusModel?.data?.length??0,
                  itemBuilder: (context,index){
                  TaskListModel model = taskListByStatusModel!.data![index];
                return TaskItem(model: model,color: Colors.blue,onDelete: (){
                  setState(() {
                    taskListByStatusModel!.data!.removeAt(index);
                  });
                },
                  changeStatus: (String status){
                    if(status !='New')
                    {
                      taskListByStatusModel!.data!.removeAt(index);
                    }
                    setState(() {

                    });

                  },
                );
              }),
    );
  }

  Widget _buildCardItem() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,

          itemCount: taskCountByStatusModel?.statusCountData?.length ?? 0,
            itemBuilder: (BuildContext context, int index) {
             final TaskStatusCountDataModel model=taskCountByStatusModel!.statusCountData![index];
            return TaskSumaryCounterWidget(title: model.sId??'0', counter:model.sum.toString(), );

            },
            ),
      ),
    );
  }

  Future<void> _getTaskListByStatus() async{
    _getTaskListByStatusProgress=true;
    setState(() {

    });
    NetWorkResponse response = await NetworkCaller.getRequest(url: Urls.taskListByStatusUrl('New'));
    _getTaskListByStatusProgress=false;
    setState(() {

    });
    if(response.isSuccess){
      taskListByStatusModel = TaskListByStatusModel.fromJson(response.body!);

    }else{
      snackBarMessage(context, response.errorMsg);
    }
  }
}


