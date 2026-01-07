import 'package:app_crew/application/login_bloc/login_bloc.dart';
import 'package:app_crew/domain/login_model/login_model.dart';
import 'package:app_crew/presentation/common/widget/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginTextField extends StatefulWidget {
  const LoginTextField({super.key});

  @override
  State<LoginTextField> createState() => _LoginTextFieldState();
}

class _LoginTextFieldState extends State<LoginTextField> {
  late TextEditingController emailController,
      passwordController,
      userNameController;
  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    userNameController = TextEditingController();
    super.initState();
  }

  clearAll() {
    emailController.clear();
    passwordController.clear();
    userNameController.clear();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    userNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loginController = BlocProvider.of<LoginBloc>(context);
    return Column(
      spacing: 10,
      children: [
        Form(
          key: loginController.key,
          child: Column(
            spacing: 10,
            children: [
              BlocConsumer<LoginBloc, LoginState>(
                listener: (context, state) {
                  if (state is LoginAuthenticationClickedState) {
                    clearAll();
                  } else if (state is LoginErrorState) {
                    CommonWidgets.getSnackbar(
                      ctx: context,
                      msg: state.msg,
                      isSuccess: false,
                    );
                  } else if (state is LoginSuccessState) {
                    final obj = LoginModel(
                      email: emailController.text.trim(),
                      password: passwordController.text.trim(),
                      userName: userNameController.text.trim(),
                    );
                    loginController.add(LoginSubmitClickedEvent(details: obj));
                  }
                },
                builder: (context, state) {
                  return Column(
                    children: [
                      if (!loginController.isSignIn)
                        CommonWidgets.customTextField(
                          controller: userNameController,
                          hint: "User Name",
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "Please Enter a valid User name";
                            }
                            return null;
                          },
                        ),
                    ],
                  );
                },
              ),
              CommonWidgets.customTextField(
                controller: emailController,
                hint: "Email",
                validator: (val) {
                  if (val == null ||
                      val.isEmpty ||
                      !loginController.emailValidatorRegExp.hasMatch(val)) {
                    return "Please Enter a valid Email";
                  }
                  return null;
                },
              ),
              BlocSelector<LoginBloc, LoginState, bool>(
                selector: (state) {
                  return loginController.isPasswordShowing;
                },
                builder: (context, state) {
                  return CommonWidgets.customTextField(
                    controller: passwordController,
                    hint: "Password",
                    suffix: InkWell(
                      enableFeedback: true,
                      onTap: () =>
                          loginController.add(LoginPasswordVisibiltyEvent()),
                      child: Icon(
                        loginController.isPasswordShowing
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return "Please Enter a valid Password";
                      } else if (val.trim().length < 6) {
                        return "Password must be at least 6 character";
                      }
                      return null;
                    },
                    isPassword: loginController.isPasswordShowing,
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
