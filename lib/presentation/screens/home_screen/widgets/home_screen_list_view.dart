import 'package:app_crew/application/home_screen_bloc/home_screen_bloc.dart';
import 'package:app_crew/domain/constants/app_constants.dart';
import 'package:app_crew/domain/database_service/database_service.dart';
import 'package:app_crew/presentation/screens/add_note_screen/add_note_screen.dart';
import 'package:app_crew/presentation/screens/view_note_screen/view_note_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class HomeScreenListView extends StatelessWidget {
  const HomeScreenListView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = BlocProvider.of<HomeScreenBloc>(context);

    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection(DatabaseService.note)
          .where("User_id", isEqualTo: AppConstants.userId)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (!snapshot.hasData ||
            snapshot.hasError ||
            snapshot.data!.docs.isEmpty) {
          return LottieBuilder.asset(
            "assets/gif/No-Data.json",
            height: 200,
            width: 200,
          );
        }
        homeController.add(
          HomeScreenNoteAssignDataEvent(data: snapshot.data?.docs),
        );
        return BlocBuilder<HomeScreenBloc, HomeScreenState>(
          builder: (context, state) =>
              homeController.data == null || homeController.data!.isEmpty
              ? LottieBuilder.asset(
                  "assets/gif/No-Data.json",
                  height: 200,
                  width: 200,
                )
              : ListView.builder(
                  itemBuilder: (context, index) {
                    final data = homeController.data?.elementAt(index);

                    return Card(
                      margin: EdgeInsets.all(10),
                      elevation: 5,
                      color: Colors.white,
                      child: ListTile(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => ViewNoteScreen(data: data),
                          ),
                        ),
                        leading: Text("${index + 1}"),
                        title: Text("${data?.data()["Title"]}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () {
                                homeController.add(
                                  HomeScreenNoteEditClickedEvent(data: data),
                                );

                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AddNoteScreen(),
                                  ),
                                );
                              },
                              icon: Icon(Icons.edit),
                            ),
                            IconButton(
                              onPressed: () {
                                homeController.add(
                                  HomeScreenNoteDeleteClickedEvent(
                                    id: "${data?.id}",
                                  ),
                                );
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  itemCount: homeController.data?.length,
                ),
        );
      },
    );
  }
}
