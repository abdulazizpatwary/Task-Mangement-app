import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/ui/screens/forgot_password_verify_email.dart';
import 'package:task_manager_app_practice/ui/screens/main_bottom_nav_bar.dart';
import 'package:task_manager_app_practice/ui/screens/sign_up_screen.dart';
import 'package:task_manager_app_practice/ui/utils/app_theme.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';
import 'package:task_manager_app_practice/ui/widgets/tm_app_bar.dart';

import '../../data/urls/urls.dart';

class AddNewTask extends StatefulWidget {
  const AddNewTask({super.key});

  static const String name = '/add-new-task';

  @override
  State<AddNewTask> createState() => _AddNewTaskState();
}

class _AddNewTaskState extends State<AddNewTask> {
  final _titleTEController = TextEditingController();
  final _descriptionTEController = TextEditingController();
  final GlobalKey<FormState>_formKey=GlobalKey<FormState>();
  bool addNewTaskInProgress=false;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: TMAppBar(),
      resizeToAvoidBottomInset: false,
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 80),
                  Text('Add New Task', style: textTheme.titleLarge),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _titleTEController,
                      decoration: InputDecoration(hintText: 'Subject'),
                    validator: (String? values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter Subject';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _descriptionTEController,
                    maxLines: 7,
                    decoration: InputDecoration(hintText: 'Description'),
                    validator: (String?values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter Description';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  Visibility(
                    visible: addNewTaskInProgress==false,
                    replacement:const CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        if(_formKey.currentState!.validate()){
                         // Navigator.pushNamedAndRemoveUntil(context, MainBottomNavBar.name, (predicate)=>false);
                          _createNewTask();

                        }
                      },
                      child: Icon(Icons.arrow_forward_ios_rounded),
                    ),
                  ),


                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  Future<void>_createNewTask()async{
    addNewTaskInProgress=true;
    setState(() {});
    Map<String,dynamic> requestBody={
      "title":_titleTEController.text.trim(),
      "description":_descriptionTEController.text.trim(),
      "status":"New"
    };
    final NetWorkResponse response = await NetworkCaller.postRequest(url: Urls.createTaskUrl,body:requestBody );
    addNewTaskInProgress=false;
    setState(() {});
    if(response.isSuccess){
      _clearData();
      snackBarMessage(context, 'new tas added');
    }else{
      snackBarMessage(context, response.errorMsg);
    }

  }
  void _clearData(){
    _titleTEController.clear();
    _descriptionTEController.clear();
  }


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _titleTEController.dispose();
    _descriptionTEController.dispose();
  }
}
