import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/models/task_list_by_status_model.dart';
import 'package:task_manager_app_practice/data/models/task_list_model.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

import '../../data/urls/urls.dart';

class TaskItem extends StatelessWidget {
  TaskItem({
    super.key,
    required this.model,
    required this.color,
    required this.onDelete,
    required this.changeStatus,
  });

  final VoidCallback onDelete;
  final Function(String status) changeStatus;
  final TaskListModel model;
  final Color color;
  TaskListByStatusModel? taskListByStatusModel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      color: Colors.white,
      child: ListTile(
        tileColor: Colors.white,
        title: Text(
          model.title ?? ' ',
          style: textTheme.titleLarge!.copyWith(fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(model.description ?? ' '),
            SizedBox(height: 8),
            Text(model.createdDate ?? 'Date: 12/12/2025'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(model.status ?? ' '),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        showDialogChangeStatus(context);
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () async {
                        await deleteTaskItem(context);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> showDialogChangeStatus(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Change Status'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text('New'),
                onTap: () async {
                  await updateStatus('New');
                },
              ),
              ListTile(
                title: Text('Completed'),
                onTap: () async {
                  await updateStatus('Completed');
                },
              ),
              ListTile(
                title: Text('Canceled'),
                onTap: () async {
                  await updateStatus('Canceled');
                },
              ),
              ListTile(
                title: Text('Progress'),
                onTap: () async {
                  await updateStatus('Progress');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> updateStatus(String status) async {
    NetWorkResponse response = await NetworkCaller.getRequest(
      url: Urls.updateStatus(model.sId!, status),
    );
    if (response.isSuccess) {
      print('successfull update');
      //final decodedData = response.body;
      //print(decodedData);
      changeStatus(status);
      //Navigator.pop(context);
    } else {
      print(response.errorMsg);
    }
  }

  Future<void> deleteTaskItem(BuildContext context) async {
    NetWorkResponse response = await NetworkCaller.getRequest(
      url: Urls.deleteTaskItemUrl(model.sId!),
    );
    if (response.isSuccess) {
      onDelete();

      snackBarMessage(context, 'SuccessFullyDeleted');
    } else {
      snackBarMessage(context, response.errorMsg);
    }
  }
}
