import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_app_practice/ui/controller/auth_controller.dart';
import 'package:task_manager_app_practice/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_practice/ui/screens/update_profile_screen.dart';

import '../utils/app_theme.dart';

class TMAppBar extends StatelessWidget implements PreferredSizeWidget{
  const TMAppBar({
    super.key,
    this.onProfile=false
  });
  final bool onProfile;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppBar(
      //automaticallyImplyLeading: false,
      backgroundColor: AppThemeTM.appTheme,
      title: GestureDetector(
        onTap: (){
          if(!onProfile){
            Navigator.pushNamed(context, UpdateProfileScreen.name,arguments: AuthController.model);
          }


        },
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: MemoryImage(base64Decode(AuthController.model?.photo ??' ')),
              onBackgroundImageError: (_,_)=>const Icon(Icons.person_2_outlined),
            ),
            SizedBox(width: 8,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AuthController.model?.fullName ??' ',
                    style: textTheme.titleSmall?.copyWith(color: Colors.white),),
                  Text(AuthController.model?.email??' ',style: textTheme.bodySmall?.copyWith(color: Colors.white),)
                ],
              ),
            ),
            IconButton(onPressed: ()async{
                await AuthController.clearData();
                Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);
            }, icon: Icon(Icons.logout)),
          ],
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}