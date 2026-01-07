import 'package:app_crew/application/login_bloc/login_bloc.dart';
import 'package:app_crew/presentation/common/widget/common_widgets.dart';
import 'package:app_crew/presentation/screens/login_screen/widgets/login_screen_authentication_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              LottieBuilder.asset(
                "assets/gif/Login 1.json",
                height: CommonWidgets.getScreenSize(context).height / 3,
                alignment: Alignment.topCenter,
              ),
              BlocProvider(
                create: (context) => LoginBloc(),
                child: LoginScreenAuthenticationPart(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
