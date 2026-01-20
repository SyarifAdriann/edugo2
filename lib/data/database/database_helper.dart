import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('edugo.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final dbFolder = Directory('${docsDir.path}/databases');
    
    if (!await dbFolder.exists()) {
      await dbFolder.create(recursive: true);
    }

    final path = join(dbFolder.path, filePath);

    return await openDatabase(
      path,
      version: 4,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 4) {
          // Drop all tables and recreate
          await db.execute('PRAGMA foreign_keys = OFF');
          
          // Drop tables in dependency order (reverse of creation)
          await db.execute('DROP TABLE IF EXISTS quiz_answers');
          await db.execute('DROP TABLE IF EXISTS quiz_attempts');
          await db.execute('DROP TABLE IF EXISTS questions');
          await db.execute('DROP TABLE IF EXISTS quizzes');
          await db.execute('DROP TABLE IF EXISTS essay_submissions');
          await db.execute('DROP TABLE IF EXISTS essays');
          await db.execute('DROP TABLE IF EXISTS materials');
          await db.execute('DROP TABLE IF EXISTS sessions');
          await db.execute('DROP TABLE IF EXISTS users');
          
          await db.execute('PRAGMA foreign_keys = ON');
          await _createDB(db, newVersion);
        }
      },
      onConfigure: _onConfigure,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _createDB(Database db, int version) async {
    // Load schema
    final schema = await rootBundle.loadString('assets/database/schema.sql');
    final schemaStatements = schema.split(';');

    for (var statement in schemaStatements) {
      if (statement.trim().isNotEmpty) {
        await db.execute(statement);
      }
    }

    // Load seed data
    final seed = await rootBundle.loadString('assets/database/seed_data.sql');
    final seedStatements = seed.split(';');

    for (var statement in seedStatements) {
      if (statement.trim().isNotEmpty) {
        await db.execute(statement);
      }
    }
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
