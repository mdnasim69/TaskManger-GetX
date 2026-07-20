class Urls {
  static String _baseUrl = "https://task.teamrabbil.com/api/v1";
  static String SignUpUrl = '$_baseUrl/Registration';
  static String SignInUrl = '$_baseUrl/Login';
  static String AddNewTaskUrl = '$_baseUrl/createTask';
  static String EmailVerifyUrl(String email) =>
      '$_baseUrl/RecoverVerifyEmail/$email';
  static String OtpVerifyUrl(String otp, String email) =>
      '$_baseUrl/RecoverVerifyOtp/$email/$otp';
  static String TaskCount = '$_baseUrl/taskStatusCount';
  static String TaskListStatusUrl(String status) => '$_baseUrl/listTaskByStatus/$status';
  static String DeleteTaskUrl(String id) => '$_baseUrl/deleteTask/$id';
  static String ChangeStatusUrl(String id,String newStatus) => '$_baseUrl/updateTaskStatus/$id/$newStatus';
}
