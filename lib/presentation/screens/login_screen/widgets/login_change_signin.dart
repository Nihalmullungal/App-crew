import 'package:app_crew/application/login_bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginChangeSignin extends StatelessWidget {
  const LoginChangeSignin({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = BlocProvider.of<LoginBloc>(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          loginController.isSignIn
              ? "Don't Have an Account? "
              : "Already have an account ",
          style: TextStyle(fontSize: 13),
        ),
        InkWell(
          onTap: () {
            loginController.add(
              loginController.isSignIn
                  ? LoginSignUpClickedEvent()
                  : LoginSignInClickedEvent(),
            );
          },
          enableFeedback: true,
          child: Text(
            loginController.isSignIn ? "Create an account" : "Login",
            style: TextStyle(color: Colors.blue, fontSize: 13),
          ),
        ),
      ],
    );
  }
}
