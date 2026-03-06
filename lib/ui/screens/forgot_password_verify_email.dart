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

class ForgotPasswordVerifyEmail extends StatefulWidget {
  const ForgotPasswordVerifyEmail({super.key});

  static const String name = '/forgot-password/verify-email';

  @override
  State<ForgotPasswordVerifyEmail> createState() => _ForgotPasswordVerifyEmailState();
}

class _ForgotPasswordVerifyEmailState extends State<ForgotPasswordVerifyEmail> {
  final _emailTEController = TextEditingController();
  final GlobalKey<FormState>_formKey=GlobalKey<FormState>();
  bool recoverVerifyProgressIndicator =false;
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
                  Text('Your Email Address', style: textTheme.titleLarge),
                  SizedBox(height: 8,),
                  Text('A 6 digit verification pin will send to your email address',style: textTheme.titleSmall,),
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
                  SizedBox(height: 24),
                  Visibility(
                    visible: recoverVerifyProgressIndicator==false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        if(_formKey.currentState!.validate()){
                          String email= _emailTEController.text.trim();
                          onTapVerifyEmail(email);


                        }
                      },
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
  Future<void>getRecoverVerifyEmail(String email)async{
    recoverVerifyProgressIndicator=true;
    setState(() {});
    NetWorkResponse response = await NetworkCaller.getRequest(url: Urls.recoverVerifyEmailUrl(email));
    if(response.isSuccess){
      print(response.body);
      _emailTEController.clear();
      Navigator.pushNamed(context, ForgotPasswordVerifyEmailPinVerification.name,arguments: email);
      snackBarMessage(context, 'SuccessFully verified');
    }
    else{
      snackBarMessage(context, response.errorMsg);
    }
    recoverVerifyProgressIndicator=false;
    setState(() {

    });
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailTEController.dispose();
  }

  void onTapVerifyEmail(String email) async{
    await getRecoverVerifyEmail(email);
  }
}
