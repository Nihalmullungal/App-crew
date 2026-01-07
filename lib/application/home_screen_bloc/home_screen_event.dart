part of 'home_screen_bloc.dart';

@immutable
sealed class HomeScreenEvent {}

class HomeScreenShowSearchEvent extends HomeScreenEvent {}

class HomeScreenSearchClearEvent extends HomeScreenEvent {}

class HomeScreenNoteSaveClickedEvent extends HomeScreenEvent {}

class HomeScreenNoteDeleteClickedEvent extends HomeScreenEvent {
  final String id;

  HomeScreenNoteDeleteClickedEvent({required this.id});
}

class HomeScreenNoteEditClickedEvent extends HomeScreenEvent {
  final dynamic data;

  HomeScreenNoteEditClickedEvent({required this.data});
}

class HomeScreenNoteFieldClearEvent extends HomeScreenEvent {}

class HomeScreenNoteAssignDataEvent extends HomeScreenEvent {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>>? data;

  HomeScreenNoteAssignDataEvent({required this.data});
}
