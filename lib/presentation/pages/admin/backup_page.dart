import 'package:flutter/material.dart';
import '../../../services/backup_service.dart';

class BackupPage extends StatefulWidget {
  const BackupPage({super.key});

  @override
  State<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends State<BackupPage> {
  bool _isExporting = false;
  final _backupService = BackupService();

  Future<void> _export() async {
    setState(() => _isExporting = true);
    try {
      await _backupService.exportDatabase();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Export started...')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backup & Restore')),
      body: Center(
        child: _isExporting
            ? const CircularProgressIndicator()
            : ElevatedButton.icon(
                onPressed: _export,
                icon: const Icon(Icons.download),
                label: const Text('Export Database'),
              ),
      ),
    );
  }
}
