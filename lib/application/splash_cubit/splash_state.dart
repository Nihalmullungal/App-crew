part of 'splash_cubit.dart';

@immutable
sealed class SplashState {}

final class SplashInitialState extends SplashState {}

final class SplashTimeChangingState extends SplashState {}

final class SplashLoginSuccessState extends SplashState {}

final class SplashLoginFailedState extends SplashState {}
