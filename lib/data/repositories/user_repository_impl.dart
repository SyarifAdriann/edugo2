import 'package:sqflite/sqflite.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../database/database_helper.dart';
import '../models/user_model.dart';

class UserRepositoryImpl implements UserRepository {
  final DatabaseHelper dbHelper;

  UserRepositoryImpl(this.dbHelper);

  @override
  Future<User?> getUserByUsername(String username) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromJson(maps.first);
    }
    return null;
  }

  @override
  Future<void> createUser(User user) async {
    final db = await dbHelper.database;
    final userModel = UserModel(
      id: user.id,
      username: user.username,
      passwordHash: user.passwordHash,
      role: user.role,
      fullName: user.fullName,
      subject: user.subject,
      createdAt: user.createdAt,
    );
    await db.insert('users', userModel.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<List<User>> getAllUsers() async {
    final db = await dbHelper.database;
    final maps = await db.query('users');
    return maps.map((e) => UserModel.fromJson(e)).toList();
  }

  @override
  Future<void> updateUser(User user) async {
    final db = await dbHelper.database;
    final userModel = UserModel(
      id: user.id,
      username: user.username,
      passwordHash: user.passwordHash,
      role: user.role,
      fullName: user.fullName,
      subject: user.subject,
      createdAt: user.createdAt,
    );
    await db.update(
      'users',
      userModel.toJson(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  @override
  Future<void> deleteUser(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}