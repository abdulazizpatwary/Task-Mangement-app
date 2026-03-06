import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/ui/controller/auth_controller.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';
import 'package:task_manager_app_practice/ui/widgets/tm_app_bar.dart';

import '../../data/models/user_model.dart';
import '../../data/urls/urls.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key, required this.model});

  static const String name = '/update-profile';
  final UserModel model;

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final _emailTEController = TextEditingController();
  final _firstNameTEController = TextEditingController();
  final _lastNameTEController = TextEditingController();
  final _mobileTEController = TextEditingController();
  final _passwordTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _updateProfileIndicator = false;
  XFile? _pickedImage;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailTEController.text = widget.model.email ?? ' ';
    _firstNameTEController.text = widget.model.firstName ?? ' ';
    _lastNameTEController.text = widget.model.lastName ?? ' ';
    _mobileTEController.text = widget.model.mobile ?? ' ';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: TMAppBar(onProfile: true),
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 45),
                  Text('Update Profile', style: textTheme.titleLarge),
                  SizedBox(height: 16),
                  _buildPhotoPicker(),
                  SizedBox(height: 8),
                  TextFormField(
                    enabled: false,
                    controller: _emailTEController,
                    decoration: InputDecoration(hintText: 'Email'),
                    validator: (String? values) {
                      if (values?.trim().isEmpty ?? true) {
                        return 'Enter Email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _firstNameTEController,
                    decoration: InputDecoration(hintText: 'first Name'),
                    validator: (String? values) {
                      if (values?.trim().isEmpty ?? true) {
                        return 'Enter first Name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _lastNameTEController,
                    decoration: InputDecoration(hintText: 'Email'),
                    validator: (String? values) {
                      if (values?.trim().isEmpty ?? true) {
                        return 'Enter last Name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _mobileTEController,
                    decoration: InputDecoration(hintText: 'mobile'),
                    validator: (String? values) {
                      if (values?.trim().isEmpty ?? true) {
                        return 'Enter mobile';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordTEController,
                    decoration: InputDecoration(hintText: 'Password'),
                  ),
                  SizedBox(height: 24),
                  Visibility(
                    visible: _updateProfileIndicator == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _postUpdateProfile();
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

  Widget _buildPhotoPicker() {
    return GestureDetector(
      onTap: ()async{
        await _pickImage();
      },
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Container(
                height: 50,

                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(child: Text('Photos')),
                ),
              ),
              SizedBox(width: 12),
              Text(_pickedImage==null?'No item selected':_pickedImage!.name),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    ImagePicker picker = ImagePicker();
    XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _pickedImage = image;
      setState(() {});
    }
  }

  Future<void> _postUpdateProfile() async {
    _updateProfileIndicator = true;
    setState(() {});
    Map<String, dynamic> requestBody = {};

    if (widget.model.firstName != _firstNameTEController.text.trim()) {
      requestBody['firstName'] = _firstNameTEController.text.trim();
    }
    if (widget.model.lastName != _lastNameTEController.text.trim()) {
      requestBody['lastName'] = _lastNameTEController.text.trim();
    }
    if (widget.model.mobile != _mobileTEController.text.trim()) {
      requestBody['mobile'] = _mobileTEController.text.trim();
    }
    if(_pickedImage !=null){
      List<int> imageBytes=await _pickedImage!.readAsBytes();
      requestBody['photo']=base64Encode(imageBytes);
    }
    if(_passwordTEController.text.isNotEmpty){
      requestBody['[password]']=_passwordTEController.text;
    }

    NetWorkResponse response = await NetworkCaller.postRequest(
      url: Urls.updateProfileUrl,
      body: requestBody,
    );
    _updateProfileIndicator = false;

    if (response.isSuccess) {
      _passwordTEController.clear();
      snackBarMessage(context, 'SuccessFully Updated');
      Navigator.pop(context);
    } else {
      snackBarMessage(context, response.errorMsg);
    }
    setState(() {});
  }
}
