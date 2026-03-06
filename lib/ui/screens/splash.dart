import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/ui/controller/auth_controller.dart';
import 'package:task_manager_app_practice/ui/screens/main_bottom_nav_bar.dart';
import 'package:task_manager_app_practice/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_practice/ui/widgets/screen_background.dart';

import '../widgets/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String name='/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _moveToNextScreen();
  }
  Future<void>_moveToNextScreen()async{
    await Future.delayed(Duration(seconds: 2));
    if(mounted){
      bool isLogged =await AuthController.isLogged();
     if(isLogged==true){
       Navigator.pushReplacementNamed(context, MainBottomNavBar.name);
     }else{
       Navigator.pushReplacementNamed(context, SignInScreen.name);
     }

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(child: AppLogo()),
    );
  }
}


