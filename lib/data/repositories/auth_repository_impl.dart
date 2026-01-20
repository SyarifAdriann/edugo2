import 'package:bcrypt/bcrypt.dart';
import 'package:sqflite/sqflite.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../database/database_helper.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final DatabaseHelper dbHelper;

  AuthRepositoryImpl(this.dbHelper);

  @override
  Future<User?> login(String username, String password) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
    );

    if (maps.isEmpty) {
      return null;
    }

    final user = UserModel.fromJson(maps.first);
    
    // Verify password
    if (BCrypt.checkpw(password, user.passwordHash)) {
      // Create session
      await db.insert('sessions', {
        'user_id': user.id,
        'login_time': DateTime.now().toIso8601String(),
      });
      return user;
    }

    return null;
  }

  @override
  Future<void> logout() async {
    final db = await dbHelper.database;
    // Clear all sessions for simplicity, or just current
    // Since we don't track session ID in app state yet, we wipe sessions
    await db.delete('sessions');
  }

  @override
  Future<User?> getCurrentUser() async {
    final db = await dbHelper.database;
    // Get latest session
    final List<Map<String, dynamic>> sessions = await db.query(
      'sessions',
      orderBy: 'login_time DESC',
      limit: 1,
    );

    if (sessions.isEmpty) {
      return null;
    }

    final userId = sessions.first['user_id'];
    final userMaps = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );

    if (userMaps.isNotEmpty) {
      return UserModel.fromJson(userMaps.first);
    }
    
    return null;
  }
}
