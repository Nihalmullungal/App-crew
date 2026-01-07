part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

class LoginSignUpClickedEvent extends LoginEvent {}

class LoginSignInClickedEvent extends LoginEvent {}

class LoginPasswordVisibiltyEvent extends LoginEvent {}

class LoginCheckingFieldsEvent extends LoginEvent {}

class LoginSubmitClickedEvent extends LoginEvent {
  final LoginModel details;

  LoginSubmitClickedEvent({required this.details});
}
