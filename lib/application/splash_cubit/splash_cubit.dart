import 'dart:async';

import 'package:app_crew/domain/constants/app_constants.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitialState()) {
    AppConstants.getSharedPreferences();

    Timer.periodic(Duration(seconds: 1), (timer) {
      time++;
      loadingtext += ".";
      emit(SplashTimeChangingState());
      if (time > 4) {
        timer.cancel();
        AppConstants.isLogin != null && AppConstants.isLogin == true
            ? emit(SplashLoginSuccessState())
            : emit(SplashLoginFailedState());
      }
    });
  }
  String loadingtext = "Loading";

  int time = 0;
}
