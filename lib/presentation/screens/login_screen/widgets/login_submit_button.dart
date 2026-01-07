import 'package:app_crew/application/login_bloc/login_bloc.dart';
import 'package:app_crew/presentation/common/widget/common_widgets.dart';
import 'package:app_crew/presentation/screens/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginSubmitButton extends StatelessWidget {
  const LoginSubmitButton({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = BlocProvider.of<LoginBloc>(context);
    return CommonWidgets.customButton(
      onPressed: () {
        loginController.add(LoginCheckingFieldsEvent());
      },
      hint: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginSignInSuccessState) {
              CommonWidgets.getSnackbar(
                ctx: context,
                msg: state.msg,
                isSuccess: true,
              );
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false,
              );
            } else if (state is LoginSignUpSuccessState) {
              CommonWidgets.getSnackbar(
                ctx: context,
                msg: state.msg,
                isSuccess: true,
              );
            }
          },
          builder: (context, state) {
            return state is LoginLoadingState
                ? CircularProgressIndicator(color: Colors.white)
                : Text("Submit", style: TextStyle(color: Colors.white));
          },
        ),
      ),
    );
  }
}
