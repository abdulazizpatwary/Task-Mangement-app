import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_manager_app_practice/data/services/network_caller.dart';
import 'package:task_manager_app_practice/data/urls/urls.dart';
import 'package:task_manager_app_practice/ui/screens/forgot_password_verify_email_reset_password.dart';
import 'package:task_manager_app_practice/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_practice/ui/screens/sign_up_screen.dart';
import 'package:task_manager_app_practice/ui/utils/app_theme.dart';
import 'package:task_manager_app_practice/ui/widgets/circular_progress_indicaor_widget.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';
import 'package:task_manager_app_practice/ui/widgets/snackbar_msg.dart';

class ForgotPasswordVerifyEmailPinVerification extends StatefulWidget {
  const ForgotPasswordVerifyEmailPinVerification({super.key, required this.email});
  final String email;

  static const String name = '/forgot-password/verify-email/pin-verification';

  @override
  State<ForgotPasswordVerifyEmailPinVerification> createState() => _ForgotPasswordVerifyEmailPinVerificationState();
}

class _ForgotPasswordVerifyEmailPinVerificationState extends State<ForgotPasswordVerifyEmailPinVerification> {
  final _pinController= PinInputController();
  final GlobalKey<FormState>_formKey=GlobalKey<FormState>();
  bool pinVerificationProgressIndicator=false;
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
                  Text('Pin Verification', style: textTheme.titleLarge),
                  SizedBox(height: 8,),
                  Text('A 6 digit verification pin has been sent to your email address',style: textTheme.titleSmall,),
                  SizedBox(height: 16),
                  MaterialPinField(length: 6,
                  keyboardType: TextInputType.number,
                  pinController: _pinController,
                  autoDismissKeyboard: true,






                  theme: MaterialPinTheme(
                    elevation: 0,
                    fillColor: Colors.white,
                    focusedFillColor: Colors.white,
                    filledFillColor: Colors.white,
                    shape:MaterialPinShape.outlined,
                    borderRadius: BorderRadius.circular(8),
                    entryAnimation: MaterialPinAnimation.fade,
                    animationDuration: Duration(microseconds: 150),
                    cellSize: Size(50, 50),
                  ),),

                  SizedBox(height: 24),
                  Visibility(
                    visible: pinVerificationProgressIndicator==false,
                    replacement: const CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        String pin = _pinController.text.trim();
                        if(_pinController.text.length==6){
                          onTapPinVerification(_pinController.text);

                        }
                        else{
                          snackBarMessage(context, 'Enter 6 digit which send to your email');
                        }
                      },
                      child: Text('Verify'),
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
    _pinController.dispose();
  }
  Future<bool>getPinVerification(String pin)async{
    pinVerificationProgressIndicator=true;
    setState(() {

    });
    NetWorkResponse response =await NetworkCaller.getRequest(url: Urls.recoverVerifyEmailPinUrl(widget.email, pin));
    pinVerificationProgressIndicator=false;
    setState(() {

    });
    if(response.isSuccess){
      print(response.body);

      return true;

    }
    else{
      snackBarMessage(context, response.errorMsg);
      return false;
    }

  }

  void onTapPinVerification(String pin)async {
    bool isSuccess=await getPinVerification(pin);
    if(isSuccess){
      List<String>emailPin=[];
      emailPin.add(widget.email);
      emailPin.add(pin);

      Navigator.pushNamed(context, ForgotPasswordVerifyEmailResetPassword.name,arguments: emailPin);
    }

  }
}
