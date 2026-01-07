import 'package:app_crew/presentation/screens/add_note_screen/add_note_screen.dart';
import 'package:flutter/material.dart';

class HomeScreenFaButton extends StatelessWidget {
  const HomeScreenFaButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => AddNoteScreen()));
      },
      shape: CircleBorder(),
      child: Icon(Icons.add),
    );
  }
}
