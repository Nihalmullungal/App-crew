import 'package:app_crew/domain/auth/firebase_authentication.dart';
import 'package:app_crew/domain/constants/app_constants.dart';
import 'package:app_crew/presentation/screens/home_screen/widgets/home_screen_fa_button.dart';
import 'package:app_crew/presentation/screens/home_screen/widgets/home_screen_list_view.dart';
import 'package:app_crew/presentation/screens/home_screen/widgets/home_screen_search_bar.dart';
import 'package:app_crew/presentation/screens/login_screen/login_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Hi ${AppConstants.userName ?? "User"}",
          style: TextStyle(fontSize: 18),
        ),
        backgroundColor: Colors.white,
        elevation: 10,
        surfaceTintColor: Colors.white,
        actions: [
          PopupMenuButton(
            color: Colors.white,
            itemBuilder: (context) => [
              PopupMenuItem(
                child: TextButton(
                  onPressed: () {
                    FirebaseAuthenctication.signOut();
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                      (route) => false,
                    );
                  },
                  child: Row(
                    spacing: 10,
                    children: [Icon(Icons.logout), Text("sign out")],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: HomeScreenFaButton(),
      body: Column(
        spacing: 10,
        children: [
          SizedBox(height: 10),
          HomeScreenSearchBar(),
          Expanded(child: HomeScreenListView()),
        ],
      ),
    );
  }
}
