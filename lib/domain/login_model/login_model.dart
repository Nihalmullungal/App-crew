class LoginModel {
  final String email;
  final String password;
  String? userName;
  String? userId;
  LoginModel({required this.email, required this.password, this.userName});
}
