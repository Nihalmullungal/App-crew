import 'package:app_crew/application/login_bloc/login_bloc.dart';
import 'package:app_crew/presentation/common/theme/app_theme.dart';
import 'package:app_crew/presentation/common/widget/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({super.key});

  @override
  Widget build(BuildContext context) {
    final size = CommonWidgets.getScreenSize(context);
    final loginController = BlocProvider.of<LoginBloc>(context);
    return Column(
      spacing: 15,
      children: [
        Text(
          "Login or Register",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              spacing: 10,
              children: [
                InkWell(
                  enableFeedback: true,
                  onTap: () => loginController.add(LoginSignUpClickedEvent()),
                  child: SizedBox(
                    height: size.height / 5,
                    width: size.width / 3,
                    child: Card(
                      semanticContainer: true,
                      elevation: 10,
                      color: AppTheme.green,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person, size: size.height / 12),
                          Text(
                            "Sign Up",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                InkWell(
                  enableFeedback: true,
                  onTap: () => loginController.add(LoginSignInClickedEvent()),
                  child: SizedBox(
                    height: size.height / 5,
                    width: size.width / 3,
                    child: Card(
                      semanticContainer: true,
                      elevation: 10,
                      color: AppTheme.browinshOrange,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person, size: size.height / 12),
                          Text(
                            "Sign In",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
