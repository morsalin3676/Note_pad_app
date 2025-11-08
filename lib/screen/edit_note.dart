import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:note_app_basic/model/note.dart';
import 'homescreen.dart';
import 'package:note_app_basic/database/database_halper.dart';

class Editnote extends StatefulWidget {
  final int id;
  final Note note;
  const Editnote({super.key, required this.id, required this.note, });

  @override
  State<Editnote> createState() => _EditnoteState();
}

class _EditnoteState extends State<Editnote> {

  late TextEditingController _TitleController;
  late TextEditingController _Descriptiontroller;

  @override
  void initState() {
    super.initState();
    _TitleController = TextEditingController(text: widget.note.title);
    _Descriptiontroller = TextEditingController(text: widget.note.description);
  }

  Future<int> updatenote(Note note) async {
    final db = await DBHalper().sqfdatabase;
    return await db.update(
      'notes',
      note.toMap(),
      where: 'id =?',
      whereArgs: [note.id],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.edit_note),
        title: Text("Edit Note"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.lightGreen,
        actions: [
          IconButton(onPressed: () async {
         final updatenotes = Note(
             id: widget.note.id,
             title: _TitleController.text,
             description: _Descriptiontroller.text,
             );
         await  updatenote(updatenotes);
         Navigator.pop(context,true);
          }, icon: Icon(Icons.chevron_right))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
           TextField(
             controller: _TitleController,
             decoration: InputDecoration(
               labelText: "Title",
               border: InputBorder.none
             )
           ),
              Divider(
                color: Colors.black,
                indent: 1.1,
                thickness: 2,
              ),
              SizedBox(height: 5,),
              TextField(
                  controller: _Descriptiontroller,
                  maxLines: null,
                  decoration: InputDecoration(
                      labelText: "Descrioption",
                      border:InputBorder.none,
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
