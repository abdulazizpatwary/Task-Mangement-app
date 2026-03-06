import 'package:task_manager_app_practice/data/models/task_count_model.dart';

class TaskStatusCountModel {
  String? status;
  List<TaskStatusCountDataModel>? statusCountData;

  TaskStatusCountModel({this.status, this.statusCountData});

  TaskStatusCountModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      statusCountData = <TaskStatusCountDataModel>[];
      json['data'].forEach((v) {
        statusCountData!.add( TaskStatusCountDataModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = status;
    if (this.statusCountData != null) {
      data['data'] = statusCountData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}


