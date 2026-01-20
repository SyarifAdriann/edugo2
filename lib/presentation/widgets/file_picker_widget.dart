import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../services/file_service.dart';

class FilePickerWidget extends StatefulWidget {
  final String label;
  final FileType type;
  final int maxSizeMB;
  final Function(String?) onFilePicked;
  final List<String>? allowedExtensions;

  const FilePickerWidget({
    super.key,
    required this.label,
    required this.type,
    required this.maxSizeMB,
    required this.onFilePicked,
    this.allowedExtensions,
  });

  @override
  State<FilePickerWidget> createState() => _FilePickerWidgetState();
}

class _FilePickerWidgetState extends State<FilePickerWidget> {
  String? _fileName;
  bool _isLoading = false;

  Future<void> _pickFile() async {
    setState(() => _isLoading = true);
    try {
      final fileService = context.read<FileService>();
      final path = await fileService.pickFile(
        type: widget.type,
        maxSizeMB: widget.maxSizeMB,
        allowedExtensions: widget.allowedExtensions,
      );

      if (path != null) {
        setState(() {
          _fileName = path.split(Platform.pathSeparator).last;
        });
        widget.onFilePicked(path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _pickFile,
              icon: const Icon(Icons.attach_file),
              label: Text(_isLoading ? 'Picking...' : 'Select File'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                _fileName ?? 'No file selected',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        if (_fileName != null)
          TextButton(
            onPressed: () {
              setState(() => _fileName = null);
              widget.onFilePicked(null);
            },
            child: const Text('Clear'),
          ),
      ],
    );
  }
}