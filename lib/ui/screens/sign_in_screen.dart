import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/models/user_model.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/ui/controller/auth_controller.dart';
import 'package:task_manager_app_practice/ui/screens/forgot_password_verify_email.dart';
import 'package:task_manager_app_practice/ui/screens/main_bottom_nav_bar.dart';
import 'package:task_manager_app_practice/ui/screens/sign_up_screen.dart';
import 'package:task_manager_app_practice/ui/utils/app_theme.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

import '../../data/urls/urls.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = '/sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailTEController = TextEditingController();
  final _passwordTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _signInProgress = false;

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
                  Text('Get Started With Us', style: textTheme.titleLarge),
                  SizedBox(height: 16),
                  TextFormField(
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
                    controller: _passwordTEController,
                    decoration: InputDecoration(hintText: 'Password'),
                    validator: (String? values) {
                      if (values?.trim().isEmpty ?? true) {
                        return 'Enter Password';
                      }
                      if (values!.length < 6) {
                        return 'Enter more than 6 digit';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  Visibility(
                    visible: _signInProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: _onTapSignIn,
                      child: Icon(Icons.arrow_forward_ios_rounded),
                    ),
                  ),
                  SizedBox(height: 48),
                  Center(
                    child: Column(
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              ForgotPasswordVerifyEmail.name,
                            );
                          },
                          child: Text('Forgot Password?'),
                        ),
                        _buildSignUpSection(),
                      ],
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

  void _onTapSignIn() {
    if (_formKey.currentState!.validate()) {
      _signIn();

    }
  }
  Future<void>_signIn()async{
    _signInProgress=true;
    setState(() {

    });
    Map<String,dynamic>requestedData={
      'email':_emailTEController.text.trim(),
      'password':_passwordTEController.text,

    };
    NetWorkResponse response =await NetworkCaller.postRequest(url: Urls.loginUrl,body: requestedData);
    _signInProgress=false;
    setState(() {

    });
    if(response.isSuccess){
      _clearText();
      String? token=response.body!['token'];
      final decodedData = response.body!['data'];
      await AuthController.saveUser(token!, UserModel.fromJson(decodedData));
      Navigator.pushReplacementNamed(context, MainBottomNavBar.name);
    }
  }

  void _clearText() {
    _emailTEController.clear();
    _passwordTEController.clear();
  }



  Widget _buildSignUpSection() {
    return RichText(
      text: TextSpan(
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        text: "Don't have account? ",
        children: [
          TextSpan(
            style: TextStyle(color: AppThemeTM.appTheme),
            text: 'Sign Up',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.pushNamed(context, SignUpScreen.name);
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
