import 'package:app_crew/application/login_bloc/login_bloc.dart';
import 'package:app_crew/presentation/screens/login_screen/widgets/login_card.dart';
import 'package:app_crew/presentation/screens/login_screen/widgets/login_change_signin.dart';
import 'package:app_crew/presentation/screens/login_screen/widgets/login_submit_button.dart';
import 'package:app_crew/presentation/screens/login_screen/widgets/login_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreenAuthenticationPart extends StatelessWidget {
  const LoginScreenAuthenticationPart({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = BlocProvider.of<LoginBloc>(context);
    return BlocSelector<LoginBloc, LoginState, bool>(
      selector: (state) => loginController.isClicked,
      builder: (context, state) {
        return loginController.isClicked
            ? Column(
                spacing: 10,
                children: [
                  Text(
                    loginController.isSignIn ? "Welcome Back" : "Get started",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  LoginTextField(),
                  LoginSubmitButton(),
                  LoginChangeSignin(),
                ],
              )
            : LoginCard();
      },
    );
  }
}
