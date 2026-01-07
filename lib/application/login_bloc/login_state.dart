part of 'login_bloc.dart';

@immutable
sealed class LoginState {}

final class LoginInitialState extends LoginState {}

final class LoginAuthenticationClickedState extends LoginState {}

final class LoginPasswordVisibilityChangedState extends LoginState {}

final class LoginLoadingState extends LoginState {}

final class LoginErrorState extends LoginState {
  final String msg;

  LoginErrorState({required this.msg});
}

final class LoginSignUpSuccessState extends LoginState {
  final String msg;

  LoginSignUpSuccessState({required this.msg});
}

final class LoginSuccessState extends LoginState {}

final class LoginSignInSuccessState extends LoginState {
  final String msg;

  LoginSignInSuccessState({required this.msg});
}
