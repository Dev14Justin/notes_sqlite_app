// lib/repositories/note_repository.dart
import '../models/note.dart';
import '../services/database_helper.dart';

class NoteRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insert(Note note) async {
    final db = await dbHelper.database;
    return await db.insert(DatabaseHelper.notesTable, note.toMap());
  }

  Future<int> update(Note note) async {
    final db = await dbHelper.database;
    note.updatedAt = DateTime.now();
    return await db.update(
      DatabaseHelper.notesTable,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await dbHelper.database;
    return await db.delete(
      DatabaseHelper.notesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Note>> getAllNotes() async {
    final db = await dbHelper.database;
    final result = await db.query(DatabaseHelper.notesTable, orderBy: 'createdAt DESC');
    return result.map((map) => Note.fromMap(map)).toList();
  }

  Future<Note?> getNoteById(int id) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      DatabaseHelper.notesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) return Note.fromMap(maps.first);
    return null;
  }
}
