import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/ui/screens/add_new_task.dart';
import 'package:task_manager_app_practice/ui/screens/forgot_password_verify_email.dart';
import 'package:task_manager_app_practice/ui/screens/forgot_password_verify_email_pin_verification.dart';
import 'package:task_manager_app_practice/ui/screens/forgot_password_verify_email_reset_password.dart';
import 'package:task_manager_app_practice/ui/screens/main_bottom_nav_bar.dart';
import 'package:task_manager_app_practice/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_practice/ui/screens/sign_up_screen.dart';
import 'package:task_manager_app_practice/ui/screens/splash.dart';
import 'package:task_manager_app_practice/ui/screens/update_profile_screen.dart';
import 'package:task_manager_app_practice/ui/utils/app_theme.dart';

import 'data/models/user_model.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});
  static GlobalKey<NavigatorState> navigateKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      theme: ThemeData(
        textTheme: TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.w600,fontSize: 28,),
          titleSmall: TextStyle(fontSize: 16,color: Colors.black45),
        ),
        inputDecorationTheme: InputDecorationTheme(

            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8),
            ),
          hintStyle: TextStyle(color: Colors.black54,fontWeight: FontWeight.w500),
          contentPadding: EdgeInsets.symmetric(horizontal: 8,vertical: 12),


        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppThemeTM.appTheme,
            foregroundColor: Colors.white,
            fixedSize: Size.fromWidth(double.maxFinite),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
            padding: EdgeInsets.all(16),

          )
        )
      ),
      initialRoute: '/',
      navigatorKey: navigateKey,
      onGenerateRoute: (setting){
        late Widget widget;
        if(setting.name==SplashScreen.name){
          widget=const SplashScreen();
        }else if(setting.name==SignInScreen.name){
          widget= const SignInScreen();
        }
        else if(setting.name==SignUpScreen.name){
          widget= const SignUpScreen();
        }
        else if(setting.name==ForgotPasswordVerifyEmail.name){
          widget= const ForgotPasswordVerifyEmail();
        }
        else if(setting.name==ForgotPasswordVerifyEmailPinVerification.name){
          String verifiedEmail = setting.arguments! as String;
          widget=  ForgotPasswordVerifyEmailPinVerification(email: verifiedEmail,);
        }
        else if(setting.name==ForgotPasswordVerifyEmailResetPassword.name){
          List<String>emailPin=setting.arguments! as List<String>;
          widget=  ForgotPasswordVerifyEmailResetPassword(emailPin: emailPin,);
        }
        else if(setting.name==MainBottomNavBar.name){
          widget= const MainBottomNavBar();
        }
        else if(setting.name==AddNewTask.name){
          widget= const AddNewTask();
        }
        else if(setting.name==UpdateProfileScreen.name){
          UserModel model =setting.arguments! as UserModel;
          widget=  UpdateProfileScreen(model: model,);
        }
        return MaterialPageRoute(builder: (_)=>widget);
      },
    );
  }
}
