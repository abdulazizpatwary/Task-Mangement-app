import 'package:task_manager_app_practice/data/models/task_list_model.dart';

class Urls {
  static const String baseUrls='https://task.teamrabbil.com/api/v1';
  static const String registrationUrl='$baseUrls/registration';
  static const String updateProfileUrl='$baseUrls/profileUpdate';
  static const String loginUrl='$baseUrls/login';
  static const String createTaskUrl='$baseUrls/createTask';
  static const String taskCountStatus='$baseUrls/taskStatusCount';
  static const String recoverResetPassUrl='$baseUrls/RecoverResetPass';
  static String taskListByStatusUrl(String status)=>'$baseUrls/listTaskByStatus/$status';
  static String deleteTaskItemUrl(String sId)=>'$baseUrls/deleteTask/$sId';
  static String updateStatus(String sId,String status)=>'$baseUrls/updateTaskStatus/$sId/$status';
  static String recoverVerifyEmailUrl(String email)=>'$baseUrls/RecoverVerifyEmail/$email';
  static String recoverVerifyEmailPinUrl(String email,String pin)=>'$baseUrls/RecoverVerifyOTP/$email/$pin';

}