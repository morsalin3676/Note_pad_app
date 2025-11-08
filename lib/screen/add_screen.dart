import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:note_app_basic/screen/homescreen.dart';

import '../database/database_halper.dart';
import '../model/note.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final fromkey = GlobalKey();

  static  TextEditingController titleTEControlar = TextEditingController();
  static  TextEditingController descriptionTEControlar = TextEditingController();

  final DBHalper dbHalper = DBHalper();

  Future<void> addnote() async {
    if (titleTEControlar.text.isEmpty || descriptionTEControlar.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("places enter your note ")));
      return ;
    }
    final note = Note(
      title: titleTEControlar.text,
      description: descriptionTEControlar.text,
    );

    await dbHalper.insertnote(note);
    titleTEControlar.clear();
    descriptionTEControlar.clear();

    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightGreenAccent,
        foregroundColor: Colors.white,
        title: Text("Add Note "),
      ),
      body: Form(
        key: fromkey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                controller: titleTEControlar,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  labelText: "   title",
                ),
              ),
              Divider(
                color: Colors.black,
              ),
              SizedBox(
                height: 10,
              ),
              Expanded(
                child: TextField(
                  maxLines: 10,
                  controller: descriptionTEControlar,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    labelText: "  descrioption",
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(),
                  ),
                  onPressed: () {
                    addnote();
                  },
                  child: Text("save note")),
            ],
          ),
        ),
      ),
    );
  }
}
