import 'package:app_crew/domain/constants/app_constants.dart';
import 'package:app_crew/domain/database_service/database_service.dart';
import 'package:app_crew/domain/note_model/note_model.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

part 'home_screen_event.dart';
part 'home_screen_state.dart';

class HomeScreenBloc extends Bloc<HomeScreenEvent, HomeScreenState> {
  HomeScreenBloc() : super(HomeScreenInitialState()) {
    on<HomeScreenShowSearchEvent>((event, emit) {
      search();
      emit(HomeScreenSearchDoneState());
    });
    on<HomeScreenSearchClearEvent>((event, emit) {
      searchController.clear();
      emit(HomeScreenSearchDoneState());
    });
    on<HomeScreenNoteSaveClickedEvent>((event, emit) async {
      final checkFieldsResult = checkFields();
      if (checkFieldsResult.runtimeType == String) {
        emit(HomeScreenSaveErrorState(msg: checkFieldsResult));
      } else {
        final obj = objectMaker(isUpdate: isEdit, model: dataTobeEdited);
        final result = isEdit
            ? await DatabaseService.updateNote(obj)
            : await DatabaseService.createNote(obj);
        if (result.runtimeType == String) {
          emit(HomeScreenSaveErrorState(msg: result.toString()));
        } else {
          add(HomeScreenNoteFieldClearEvent());
          emit(HomeScreenSaveSuccessState(msg: "Note Saved Succesfully"));
        }
      }
    });
    on<HomeScreenNoteFieldClearEvent>((event, emit) {
      titleController.clear();
      contentController.clear();
      isEdit = false;
      add(HomeScreenSearchClearEvent());
    });
    on<HomeScreenNoteAssignDataEvent>((event, emit) {
      tempData?.clear();
      data?.clear();
      tempData = (event.data);
      data = [...tempData!];
      add(HomeScreenSearchClearEvent());
    });
    on<HomeScreenNoteEditClickedEvent>((event, emit) {
      isEdit = true;
      titleController.text = event.data?["Title"];
      contentController.text = event.data?["Content"];
      dataTobeEdited = event.data;
      emit(HomeScreenSearchDoneState());
    });
    on<HomeScreenNoteDeleteClickedEvent>((event, emit) async {
      final result = await DatabaseService.deleteNote(event.id);
      if (result.runtimeType == String) {
        emit(HomeScreenSaveErrorState(msg: result.toString()));
      } else {
        emit(HomeScreenDeleteSuccessState(msg: "Note Deleted Succesfully"));
      }
    });
  }

  bool isEdit = false;
  dynamic dataTobeEdited;
  TextEditingController searchController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();
  List<QueryDocumentSnapshot<Map<String, dynamic>>>? data = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>>? tempData = [];

  dynamic checkFields() {
    if (titleController.text.trim().isEmpty) {
      return "Please enter a title for the note";
    } else if (contentController.text.trim().isEmpty) {
      return "Please enter content of the note";
    }
    return true;
  }

  NoteModel objectMaker({required bool isUpdate, dynamic model}) {
    final date = DateTime.now();

    return NoteModel(
      id: isUpdate ? model.id : null,
      title: titleController.text.trim(),
      content: contentController.text.trim(),
      createdAt: isUpdate
          ? "${model?["Created_At"]}"
          : "${date.day} - ${date.month} - ${date.year} ${date.hour} - ${date.minute} - ${date.second}",
      updatedAt:
          "${date.day} - ${date.month} - ${date.year} ${date.hour} - ${date.minute} - ${date.second}",
      userId: AppConstants.userId ?? "user",
    );
  }

  search() {
    if (tempData == null) return;
    data?.clear();
    for (int i = 0; i < tempData!.length; i++) {
      if (tempData![i]["Title"].toString().contains(
        searchController.text.trim(),
      )) {
        data?.add(tempData![i]);
      }
    }
  }
}
