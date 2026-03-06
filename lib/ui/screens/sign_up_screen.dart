import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_practice/ui/utils/app_theme.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

import '../../data/urls/urls.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailTEController = TextEditingController();
  final _firstNameTEController = TextEditingController();
  final _lastNameTEController = TextEditingController();
  final _mobileTEController = TextEditingController();
  final _passwordTEController = TextEditingController();
  final GlobalKey<FormState>_formKey=GlobalKey<FormState>();
   bool _signUpInProgress=false;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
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
                  Text('Join With Us', style: textTheme.titleLarge),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _emailTEController,
                      decoration: InputDecoration(hintText: 'Email'),
                    validator: (String? values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter Email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8,),
                  TextFormField(
                    controller: _firstNameTEController,
                    decoration: InputDecoration(hintText: 'first Name'),
                    validator: (String? values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter first Name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8,),
                  TextFormField(
                    controller: _lastNameTEController,
                    decoration: InputDecoration(hintText: 'last Name'),
                    validator: (String? values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter last Name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8,),
                  TextFormField(
                    controller: _mobileTEController,
                    decoration: InputDecoration(hintText: 'mobile'),
                    validator: (String? values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter mobile';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordTEController,
                    decoration: InputDecoration(hintText: 'Password'),
                    validator: (String?values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter Password';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  Visibility(
                    visible: _signUpInProgress==false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: _onTapSignUpButton ,
                      child: Icon(Icons.arrow_forward_ios_rounded),
                    ),
                  ),
                  SizedBox(height: 48),
                  Center(
                    child: _buildSignInSection(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  void _onTapSignUpButton(){
    if(_formKey.currentState!.validate()){
      _registerUser();

    }
  }
  Future<void>_registerUser()async{
    _signUpInProgress=true;
    setState(() {});
    Map<String,dynamic>registrationBody={
      "email":_emailTEController.text.trim(),
      "firstName":_firstNameTEController.text.trim(),
      "lastName":_lastNameTEController.text.trim(),
      "mobile":_mobileTEController.text.trim(),
      "password":_passwordTEController.text,
      "photo":""

    };
    final NetWorkResponse response = await NetworkCaller.postRequest(url: Urls.registrationUrl,body: registrationBody);
    _signUpInProgress=false;
    setState(() {});
    if(response.isSuccess){
      _clearTextField();
      if(!mounted)return;
      snackBarMessage(context, 'Resgistered Succssfully');

      Navigator.pop(context);
    }
    else{
      if(!mounted)return;
      snackBarMessage(context, response.errorMsg);
    }

  }
  void _clearTextField(){
    _emailTEController.clear();
    _passwordTEController.clear();
    _firstNameTEController.clear();
    _lastNameTEController.clear();
    _mobileTEController.clear();
  }

  Widget _buildSignInSection() {
    return RichText(
      text: TextSpan(
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        text: "Have account? ",
        children: [
          TextSpan(
            style: TextStyle(color: AppThemeTM.appTheme),
            text: 'Sign In',
            recognizer: TapGestureRecognizer()..onTap = () {
              Navigator.pushReplacementNamed(context, SignInScreen.name);
            },
          ),
        ],
      ),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailTEController.dispose();
    _passwordTEController.dispose();
  }
}
