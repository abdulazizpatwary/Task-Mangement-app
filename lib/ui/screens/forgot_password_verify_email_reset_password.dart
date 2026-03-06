import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/data/urls/urls.dart';
import 'package:task_manager_app_practice/ui/screens/forgot_password_verify_email_pin_verification.dart';
import 'package:task_manager_app_practice/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_practice/ui/screens/sign_up_screen.dart';
import 'package:task_manager_app_practice/ui/utils/app_theme.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

class ForgotPasswordVerifyEmailResetPassword extends StatefulWidget {
  const ForgotPasswordVerifyEmailResetPassword({super.key, required this.emailPin});
  final List<String>emailPin;

  static const String name = '/forgot-password/verify-email/reset-password';

  @override
  State<ForgotPasswordVerifyEmailResetPassword> createState() => _ForgotPasswordVerifyEmailResetPasswordState();
}

class _ForgotPasswordVerifyEmailResetPasswordState extends State<ForgotPasswordVerifyEmailResetPassword> {
  final _newPasswordTEController = TextEditingController();
  final _confirmPasswordTEController = TextEditingController();
  bool resetPasswordProgressIndicator=false;
  final GlobalKey<FormState>_formKey=GlobalKey<FormState>();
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
                  Text('Set Password', style: textTheme.titleLarge),
                  SizedBox(height: 8,),
                  Text('Maximum length password 8 character with Letters and numbers combination',style: textTheme.titleSmall,),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _newPasswordTEController,
                      decoration: InputDecoration(hintText: 'New Password'),
                    validator: (String? values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter password';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8,),
                  TextFormField(
                    controller: _confirmPasswordTEController,
                    decoration: InputDecoration(hintText: 'Confirm PassWord'),
                    validator: (String? values){
                      if(values?.trim().isEmpty??true){
                        return 'Enter password';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  Visibility(
                    visible: resetPasswordProgressIndicator==false,
                    replacement:const CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        if(_formKey.currentState!.validate() && _newPasswordTEController.text==_confirmPasswordTEController.text){
                          onTapresetPassword(_newPasswordTEController.text);
                          //Navigator.pushNamed(context, ForgotPasswordVerifyEmailPinVerification.name);

                        }else{
                          snackBarMessage(context, 'Enter same password');
                        }
                      },
                      child: const Text('Confirm'),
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
              Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name,(predicate)=>false);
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
    _newPasswordTEController.dispose();
    _confirmPasswordTEController.dispose();
  }
  Future<bool> setNewPassword(String password)async{
    resetPasswordProgressIndicator =true;
    setState(() {});
    Map<String,dynamic>requestBody={
      'email':widget.emailPin[0],
      'OTP':widget.emailPin[1],
      'password':password
    };
    NetWorkResponse  response = await NetworkCaller.postRequest(url: Urls.recoverResetPassUrl,body: requestBody);
    resetPasswordProgressIndicator=false;
    setState(() {

    });
    if(response.isSuccess){
      snackBarMessage(context, 'Updated Password');
      return true;
    }
    else{
      snackBarMessage(context, response.errorMsg);
      return false;
    }
    
    
  }

  void onTapresetPassword(String text)async {
    bool isSuccess= await setNewPassword(text);
    if(isSuccess){
      Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);
    }else{
      _newPasswordTEController.clear();
      _confirmPasswordTEController.clear();
    }
    
  }
}
