import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sqflite/sqflite.dart';

class BackupService {
  Future<void> exportDatabase() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final dbPath = join(docsDir.path, 'databases', 'edugo.db');
    final dbFile = File(dbPath);

    if (!await dbFile.exists()) {
      throw Exception('Database file not found');
    }

    // Create a copy in a temporary directory to share
    // (Some apps can't read internal app storage directly via share intent)
    // Actually, share_plus with XFile usually handles it, but safer to copy to cache/temp.
    // But docsDir/databases is private.
    // Let's copy to temporaryDirectory.
    
    final tempDir = await getTemporaryDirectory();
    final backupPath = join(tempDir.path, 'edugo_backup_${DateTime.now().millisecondsSinceEpoch}.db');
    
    // Check if WAL/SHM files exist (SQLite WAL mode)
    // If WAL is enabled, we should checkpoint or copy them too.
    // Default sqflite openDatabase usually handles this or we just copy main .db if not in WAL.
    // We didn't enable WAL explicitly.
    
    await dbFile.copy(backupPath);
    
    final xFile = XFile(backupPath);
    await Share.shareXFiles([xFile], text: 'EduGo LMS Database Backup');
  }
}
