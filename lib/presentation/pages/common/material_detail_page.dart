import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/material.dart';
import '../../../services/file_service.dart';
import 'pdf_viewer_page.dart';

class MaterialDetailPage extends StatelessWidget {
  final MaterialEntity material;

  const MaterialDetailPage({super.key, required this.material});

  void _openFile(BuildContext context, String path) {
    context.read<FileService>().openLocalFile(path).catchError((e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    });
  }

  void _viewPdf(BuildContext context, String path) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PdfViewerPage(path: path, title: material.title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(material.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (material.description != null && material.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  material.description!,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            if (material.imagePath != null)
              GestureDetector(
                onTap: () => _openFile(context, material.imagePath!),
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: FileImage(File(material.imagePath!)),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            if (material.textContent != null)
              Text(material.textContent!),
            const SizedBox(height: 24),
            if (material.pdfPath != null)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _viewPdf(context, material.pdfPath!),
                      icon: const Icon(Icons.picture_as_pdf),
                      label: const Text('View PDF'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.open_in_new),
                    onPressed: () => _openFile(context, material.pdfPath!),
                    tooltip: 'Open Externally',
                  ),
                ],
              ),
            if (material.videoPath != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: ElevatedButton.icon(
                  onPressed: () => _openFile(context, material.videoPath!),
                  icon: const Icon(Icons.video_library),
                  label: const Text('Play Video (External)'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
