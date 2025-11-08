import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:note_app_basic/database/database_halper.dart';
import 'package:note_app_basic/model/note.dart';
import 'package:note_app_basic/screen/add_screen.dart';
import 'package:note_app_basic/screen/edit_note.dart';
import 'package:note_app_basic/screen/read_note.dart';
import 'add_screen.dart';
class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  TextEditingController titleTEControlar = TextEditingController();
  TextEditingController descriptionTEControlar = TextEditingController();

  final DBHalper dbHalper = DBHalper(); // create object DBHalper class
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadnote();
  }

  Future<void> loadnote() async {
    final data = await dbHalper.getnote();
    setState(() {
      notes = data;
    });
  }


  Future<void> deletnote(int id) async {
    await dbHalper.deletnote(id);
    if (mounted) {
      setState(() {
        loadnote();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.note_add),
        title: Text("Simple Note Pad"),
        centerTitle: true,
        backgroundColor: Colors.lightGreen,
        foregroundColor: Colors.white,
      ),
      body: notes.isEmpty
          ? Center(
              child: Text(
                "no add note available ",
                style: TextStyle(
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
            )
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return GestureDetector(
                  onDoubleTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => ReadNote(id: index, note: note)));
                  },
                  child: Card(
                    color: Colors.white60,
                    child: ListTile(
                      title: Text(note.title),
                      subtitle: Text(note.description, maxLines: 2,overflow: TextOverflow.ellipsis,),
                      trailing: Container(
                        width: 100,
                        child: Row(
                          children: [
                            IconButton(
                                onPressed: () async{
                                 final result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              Editnote(id: index, note: note)
                                      ));
                                 if(result == true){
                                   loadnote();
                                 }
                                },
                                icon: Icon(Icons.edit)),
                            IconButton(
                                onPressed: () {
                                  buildShowDialog(context, note);
                                },
                                icon: Icon(Icons.delete)),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lightGreen,
        foregroundColor: Colors.white,
        onPressed: ()async {
        final result = await Navigator.push(context,
            MaterialPageRoute(builder: (_)=>AddScreen()));
         if(result == true){
          loadnote();
         }
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Future<dynamic> buildShowDialog(BuildContext context, Note note) {
    return showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            title: Text("Delet Note"),
            content: Text(
              " Are you sure, delet this note?",
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () {
                    if (note.id != null) deletnote(note.id!);
                    Navigator.pop(context);
                  },
                  child: Text("yes")),
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("no")),
            ],
          );
        }
       );
  }
}


// => showDialog(
// context: context,
// builder: (context) => AlertDialog(
// title: Center(child: Text("Add Note")),
// content: Container(
// width: 170,
// height: 350,
// child: Form(
// key: fromkey,
// child: Column(
// children: [
// TextField(
// controller: titleTEControlar,
// decoration: InputDecoration(
// border: OutlineInputBorder(),
// hintText: 'title here',
// labelText: "title",
// ),
// ),
// SizedBox(
// height: 10,
// ),
// TextField(
// maxLines: 5,
// controller: descriptionTEControlar,
// decoration: InputDecoration(
// border: OutlineInputBorder(),
// hintText: 'descrioption here',
// labelText: "descrioption",
// ),
// ),
// SizedBox(
// height: 20,
// ),
// ElevatedButton(
// style: ElevatedButton.styleFrom(
// backgroundColor: Colors.green,
// foregroundColor: Colors.black,
// shape: RoundedRectangleBorder(),
// ),
// onPressed: () {
// addnote();
// },
// child: Text("save note")),
// ],
// ),
// ),
// ),
// ),
// ),