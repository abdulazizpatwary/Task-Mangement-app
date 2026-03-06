import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:task_manager_app_practice/app.dart';
import 'package:task_manager_app_practice/ui/controller/auth_controller.dart';
import 'package:task_manager_app_practice/ui/screens/sign_in_screen.dart';

class NetWorkResponse {
  final int statusCode;
  final bool isSuccess;
  final Map<String, dynamic>? body;
  final String errorMsg;

  NetWorkResponse({
    required this.statusCode,
    required this.isSuccess,
    this.body,
    this.errorMsg = 'Something Went wrong',
  });
}
class NetworkCaller {
  static Future<NetWorkResponse>getRequest({required String url, Map<String,dynamic>?body,String? errorMsg})async{
    try{
      Uri uri = Uri.parse(url);
      Response response = await get(uri,headers: {
        'token':AuthController.accessToken??' '
      });
      print(response.body);
      print(response.statusCode);
      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        return NetWorkResponse(statusCode: response.statusCode,
            isSuccess: true,
            body: decodedData);
      } else if(response.statusCode==401){
        await _logOut();
        return NetWorkResponse(
          statusCode: response.statusCode, isSuccess: false,);
      }
      else {
        return NetWorkResponse(
          statusCode: response.statusCode, isSuccess: false,);
      }
    }catch(e){
      return NetWorkResponse(statusCode: -1, isSuccess: false,errorMsg: e.toString());
    }
  }
  static Future<NetWorkResponse>postRequest({required String url, Map<String,dynamic>?body,String? errorMsg})async{
    try{
      Uri uri = Uri.parse(url);
      Response response = await post(uri, headers: {
        'Content-type': 'application/json',
        'token':AuthController.accessToken??' '
      },
          body: jsonEncode(body)
      );
      print(response.body);
      print(response.statusCode);
      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        return NetWorkResponse(statusCode: response.statusCode,
            isSuccess: true,
            body: decodedData);
      }else if(response.statusCode==401){
        await _logOut();
        return NetWorkResponse(
          statusCode: response.statusCode, isSuccess: false,);
      } else {
        return NetWorkResponse(
          statusCode: response.statusCode, isSuccess: false,);
      }
    }catch(e){
      return NetWorkResponse(statusCode: -1, isSuccess: false,errorMsg: e.toString());
    }
  }
 static Future<void>_logOut()async{
    await AuthController.clearData();
    Navigator.pushNamedAndRemoveUntil(TaskManager.navigateKey.currentContext!, SignInScreen.name, (predicate)=>false);

  }

}
