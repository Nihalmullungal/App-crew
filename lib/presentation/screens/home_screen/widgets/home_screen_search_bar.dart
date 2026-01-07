import 'package:app_crew/application/home_screen_bloc/home_screen_bloc.dart';
import 'package:app_crew/presentation/common/widget/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreenSearchBar extends StatelessWidget {
  const HomeScreenSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = BlocProvider.of<HomeScreenBloc>(context);

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: CommonWidgets.customTextField(
        controller: homeController.searchController,
        hint: "Search By title",
        onChanged: (val) => homeController.add(HomeScreenShowSearchEvent()),
        suffix: InkWell(
          enableFeedback: true,
          onTap: () => homeController.add(HomeScreenSearchClearEvent()),
          child: BlocConsumer<HomeScreenBloc, HomeScreenState>(
            listener: (context, state) {
              if (state is HomeScreenDeleteSuccessState) {
                CommonWidgets.getSnackbar(
                  ctx: context,
                  msg: state.msg,
                  isSuccess: true,
                );
              }
            },
            builder: (context, state) {
              return homeController.searchController.text.isEmpty
                  ? SizedBox()
                  : Icon(Icons.clear);
            },
          ),
        ),
      ),
    );
  }
}
