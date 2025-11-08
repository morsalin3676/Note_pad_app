import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:note_app_basic/model/note.dart';
import 'homescreen.dart';

class ReadNote extends StatelessWidget {
  final int id;
   final Note note;
  const ReadNote({super.key, required this.id, required this.note, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.note_outlined),
        title: Text("Read Note"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.lightGreen,

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
                Text("Title: ${note.title}", style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold),),
              Divider(
                color: Colors.black,
                indent: 1.1,
                thickness: 2,
              ),
              SizedBox(height: 5,),
              Text("${note.description}", style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500))
            ],
          ),
        ),
      ),
    );
  }
}
