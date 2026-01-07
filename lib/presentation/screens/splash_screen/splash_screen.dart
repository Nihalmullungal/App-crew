import 'package:app_crew/application/splash_cubit/splash_cubit.dart';
import 'package:app_crew/presentation/screens/home_screen/home_screen.dart';
import 'package:app_crew/presentation/screens/login_screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final splashController = BlocProvider.of<SplashCubit>(context);
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: BlocConsumer<SplashCubit, SplashState>(
              listener: (context, state) {
                if (state is SplashLoginSuccessState) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                } else if (state is SplashLoginFailedState) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                }
              },
              builder: (context, state) {
                return AnimatedDefaultTextStyle(
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  child: Text(splashController.loadingtext),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
