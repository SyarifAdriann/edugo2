import 'package:sqflite/sqflite.dart';
import '../../domain/entities/material.dart';
import '../../domain/repositories/material_repository.dart';
import '../database/database_helper.dart';
import '../models/material_model.dart';

class MaterialRepositoryImpl implements MaterialRepository {
  final DatabaseHelper dbHelper;

  MaterialRepositoryImpl(this.dbHelper);

  @override
  Future<void> createMaterial(MaterialEntity material) async {
    final db = await dbHelper.database;
    final model = MaterialModel(
      id: material.id,
      title: material.title,
      description: material.description,
      subject: material.subject,
      textContent: material.textContent,
      imagePath: material.imagePath,
      pdfPath: material.pdfPath,
      videoPath: material.videoPath,
      guruId: material.guruId,
      createdAt: material.createdAt,
    );
    await db.insert('materials', model.toJson());
  }

  @override
  Future<List<MaterialEntity>> getMaterials({String? subject}) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'materials',
      where: subject != null ? 'subject = ?' : null,
      whereArgs: subject != null ? [subject] : null,
      orderBy: 'created_at DESC',
    );
    return maps.map((e) => MaterialModel.fromJson(e)).toList();
  }

  @override
  Future<List<MaterialEntity>> getMaterialsByGuru(int guruId) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'materials',
      where: 'guru_id = ?',
      whereArgs: [guruId],
      orderBy: 'created_at DESC',
    );
    return maps.map((e) => MaterialModel.fromJson(e)).toList();
  }

  @override
  Future<MaterialEntity?> getMaterialById(int id) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'materials',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return MaterialModel.fromJson(maps.first);
    }
    return null;
  }

  @override
  Future<void> deleteMaterial(int id) async {
    final db = await dbHelper.database;
    await db.delete('materials', where: 'id = ?', whereArgs: [id]);
  }
}