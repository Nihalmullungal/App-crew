import 'package:app_crew/domain/auth/firebase_authentication.dart';
import 'package:app_crew/domain/login_model/login_model.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState()) {
    on<LoginSignInClickedEvent>((event, emit) {
      isClicked = true;
      isSignIn = true;
      isPasswordShowing = true;
      emit(LoginAuthenticationClickedState());
    });
    on<LoginSignUpClickedEvent>((event, emit) {
      isClicked = true;
      isSignIn = false;
      isPasswordShowing = true;
      emit(LoginAuthenticationClickedState());
    });
    on<LoginCheckingFieldsEvent>((event, emit) {
      final result = checking();
      emit(
        result
            ? LoginSuccessState()
            : LoginErrorState(msg: "Please enter a valid creditentials"),
      );
    });
    on<LoginPasswordVisibiltyEvent>((event, emit) {
      isPasswordShowing = !isPasswordShowing;
      emit(LoginPasswordVisibilityChangedState());
    });
    on<LoginSubmitClickedEvent>((event, emit) async {
      emit(LoginLoadingState());
      final result = isSignIn
          ? await FirebaseAuthenctication.signIn(event.details)
          : await FirebaseAuthenctication.signUp(event.details);
      if (result.runtimeType == bool) {
        if (!isSignIn) {
          isSignIn = true;
          emit(
            LoginSignUpSuccessState(
              msg:
                  "Registration Success. Please check your mail to Verify the email.",
            ),
          );
        } else {
          emit(LoginSignInSuccessState(msg: "Welcome!!!"));
        }
      } else {
        emit(LoginErrorState(msg: result.toString()));
      }
    });
  }

  bool isClicked = false, isSignIn = false, isPasswordShowing = true;

  final key = GlobalKey<FormState>();
  final RegExp emailValidatorRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );
  bool checking() {
    if (!key.currentState!.validate()) {
      return false;
    }
    return true;
  }
}
