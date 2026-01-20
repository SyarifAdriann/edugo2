import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' hide MaterialState;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/material.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/material/material_bloc.dart';
import '../../blocs/material/material_event.dart';
import '../../blocs/material/material_state.dart';
import '../../widgets/file_picker_widget.dart';
import '../../../services/file_service.dart';

class MaterialFormPage extends StatefulWidget {
  const MaterialFormPage({super.key});

  @override
  State<MaterialFormPage> createState() => _MaterialFormPageState();
}

class _MaterialFormPageState extends State<MaterialFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _contentController = TextEditingController();

  String? _imagePath;
  String? _pdfPath;
  String? _videoPath;

  bool _isSaving = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) return;

    setState(() => _isSaving = true);
    try {
      final fileService = context.read<FileService>();
      String? savedImage;
      String? savedPdf;
      String? savedVideo;

      if (_imagePath != null) {
        savedImage = await fileService.saveFile(_imagePath!, 'materials/images');
      }
      if (_pdfPath != null) {
        savedPdf = await fileService.saveFile(_pdfPath!, 'materials/pdfs');
      }
      if (_videoPath != null) {
        savedVideo = await fileService.saveFile(_videoPath!, 'materials/videos');
      }

      final material = MaterialEntity(
        title: _titleController.text,
        description: _descController.text,
        subject: authState.user.subject ?? 'General',
        textContent: _contentController.text,
        imagePath: savedImage,
        pdfPath: savedPdf,
        videoPath: savedVideo,
        guruId: authState.user.id!,
        createdAt: DateTime.now().toIso8601String(),
      );

      if (mounted) {
        context.read<MaterialBloc>().add(CreateMaterial(material));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final subject = authState is AuthAuthenticated ? (authState.user.subject ?? 'General') : 'General';

    return Scaffold(
      appBar: AppBar(title: const Text('Create Material')),
      body: BlocListener<MaterialBloc, MaterialState>(
        listener: (context, state) {
          if (state is MaterialOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Material Created!')),
            );
            Navigator.pop(context);
          } else if (state is MaterialFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
            setState(() => _isSaving = false);
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  initialValue: subject,
                  decoration: const InputDecoration(labelText: 'Mata Pelajaran', enabled: false),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 2,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _contentController,
                  decoration: const InputDecoration(labelText: 'Text Content'),
                  maxLines: 4,
                ),
                const SizedBox(height: 24),
                FilePickerWidget(
                  label: 'Image (Max 10MB)',
                  type: FileType.image,
                  maxSizeMB: 10,
                  onFilePicked: (path) => _imagePath = path,
                ),
                const SizedBox(height: 16),
                FilePickerWidget(
                  label: 'PDF (Max 5MB)',
                  type: FileType.custom,
                  allowedExtensions: ['pdf'],
                  maxSizeMB: 5,
                  onFilePicked: (path) => _pdfPath = path,
                ),
                const SizedBox(height: 16),
                FilePickerWidget(
                  label: 'Video (Stored Only)',
                  type: FileType.video,
                  maxSizeMB: 50,
                  onFilePicked: (path) => _videoPath = path,
                ),
                const SizedBox(height: 32),
                _isSaving
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _submit,
                          child: const Text('Save Material'),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
