import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_app_practice/data/models/user_model.dart';

class AuthController {
  static String? accessToken;
  static UserModel? model;
  static const String _accessTokenKey='access-token';
  static const String _userDataKey='user-data';
  static Future<void>saveUser(String access_token,UserModel userModel)async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_accessTokenKey, access_token);
    await sharedPreferences.setString(_userDataKey, jsonEncode(userModel.toJson()));
    accessToken=access_token;
     model=userModel;

  }
  static Future<void>getUser()async{
    SharedPreferences sharedPreferences =await SharedPreferences.getInstance();
    accessToken =sharedPreferences.getString(_accessTokenKey);
    String? userData=sharedPreferences.getString(_userDataKey);
     model =UserModel.fromJson(jsonDecode(userData!));
  }
  static Future<void>clearData()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    accessToken=null;
    model=null;
    await sharedPreferences.clear();

  }
  static Future<bool>isLogged()async{
    SharedPreferences sharedPreferences =await SharedPreferences.getInstance();
    String? token=sharedPreferences.getString(_accessTokenKey);
    if(token !=null){
      await getUser();
      return true;
    }else{
      return false;
    }

  }
}