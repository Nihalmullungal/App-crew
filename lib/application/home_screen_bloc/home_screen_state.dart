part of 'home_screen_bloc.dart';

@immutable
sealed class HomeScreenState {}

final class HomeScreenInitialState extends HomeScreenState {}

final class HomeScreenSearchDoneState extends HomeScreenState {}

final class HomeScreenSaveErrorState extends HomeScreenState {
  final String msg;

  HomeScreenSaveErrorState({required this.msg});
}

final class HomeScreenSaveSuccessState extends HomeScreenState {
  final String msg;

  HomeScreenSaveSuccessState({required this.msg});
}

final class HomeScreenDeleteSuccessState extends HomeScreenState {
  final String msg;

  HomeScreenDeleteSuccessState({required this.msg});
}
