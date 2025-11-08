import 'package:note_app_basic/model/note.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHalper {

  static Database? _database;

  Future<Database> get sqfdatabase async {
    if (_database != null) _database!;
    _database = await OpenDB();
    return _database!;
  }

  Future<Database> OpenDB() async {
    var dbPath = await getDatabasesPath();
    String path = join(dbPath, 'note.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createdb,
    );
  }

  Future _createdb(Database db, int version) async {
    return await db.execute(
        '''
        CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT, 
        title TEXT,
        description TEXT
        )
      '''
    );
  }

  Future<int> insertnote(Note note) async {
    final db = await sqfdatabase;
    return await db.insert('notes', note.toMap());
  }



  Future<int> deletnote(int id ) async {
    final db = await sqfdatabase;
    return await db.delete(
      'notes',
      where: 'id =?',
      whereArgs:  [id],
    );
  }

  Future<List<Note>> getnote() async {
    final db = await sqfdatabase;
    final List<Map<String , dynamic>> maplist = await db.query('notes');
    return List.generate(maplist.length, (index) => Note.fromMap(maplist[index])).toList();
  }

}