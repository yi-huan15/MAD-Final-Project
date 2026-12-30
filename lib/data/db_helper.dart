import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/artefact.dart';

class DbHelper {
  DbHelper._(); // private constructor: only one instance exists
  static final DbHelper instance = DbHelper._();

  static const _table = 'artefacts';
  Future<Database>? _db;

  // Cache the Future so two early callers cannot open the file twice.
  Future<Database> get database => _db ??= _open();

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'css3344_BCS24090005.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => db.execute('''
        CREATE TABLE $_table (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          origin TEXT NOT NULL,
          category TEXT NOT NULL,
          description TEXT NOT NULL
        )
      '''),
    );
  }

  Future<int> insert(Artefact a) async =>
      (await database).insert(_table, a.toMap());

  Future<List<Artefact>> queryAll() async {
    final rows = await (await database).query(_table, orderBy: 'id DESC');
    return rows.map(Artefact.fromMap).toList();
  }

  Future<int> update(Artefact a) async => (await database)
      .update(_table, a.toMap(), where: 'id = ?', whereArgs: [a.id]);

  Future<int> delete(int id) async =>
      (await database).delete(_table, where: 'id = ?', whereArgs: [id]);
}
