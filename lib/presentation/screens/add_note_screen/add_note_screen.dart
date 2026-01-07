import 'package:app_crew/application/home_screen_bloc/home_screen_bloc.dart';
import 'package:app_crew/presentation/common/widget/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNoteScreen extends StatelessWidget {
  const AddNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = BlocProvider.of<HomeScreenBloc>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
            homeController.add(HomeScreenNoteFieldClearEvent());
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        actions: [
          TextButton(
            onPressed: () {
              homeController.add(HomeScreenNoteSaveClickedEvent());
            },
            child: BlocConsumer<HomeScreenBloc, HomeScreenState>(
              listener: (context, state) {
                if (state is HomeScreenSaveErrorState) {
                  CommonWidgets.getSnackbar(
                    ctx: context,
                    msg: state.msg,
                    isSuccess: false,
                  );
                } else if (state is HomeScreenSaveSuccessState) {
                  Navigator.of(context).pop();
                  CommonWidgets.getSnackbar(
                    ctx: context,
                    msg: state.msg,
                    isSuccess: true,
                  );
                }
              },
              builder: (context, state) {
                return Text("Save");
              },
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            spacing: 10,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 10),
              CommonWidgets.customTextField(
                controller: homeController.titleController,
                isBorderNeeded: false,
                hint: 'title',
              ),
              CommonWidgets.customTextField(
                controller: homeController.contentController,
                hint: 'Content',
                isBorderNeeded: false,
                maxLines: null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
