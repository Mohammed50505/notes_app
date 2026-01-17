import 'package:flutter/material.dart';
import 'package:flutter_application_1/model.dart';
import 'package:flutter_application_1/NewNoteScreen.dart'; // فقط نسخة واحدة

class NoteDetailsScreen extends StatelessWidget {
  final Notemodel noteToEdit;
  final int index;

  const NoteDetailsScreen({
    super.key,
    required this.noteToEdit,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Back",
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.w400, color: Color(0xff04332D)),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Color(0xff04332D),
                borderRadius: BorderRadius.circular(15),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                icon: Icon(Icons.edit, color: Colors.white),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Newnotescreen(
                        noteToEdit: noteToEdit,
                        index: index,
                      ),
                    ),
                  );

                  if (result == true) {
                    Navigator.pop(context, true);
                  }
                },
              ),
            ),
          ),
        ],
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              noteToEdit.title ?? "",
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xff04332D)),
            ),
            SizedBox(height: 16),
            Text(
              noteToEdit.typesomething ?? "",
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),
            SizedBox(height: 10),
            Text(
              "Created: ${noteToEdit.date}",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
