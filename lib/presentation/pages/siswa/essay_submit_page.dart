import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/essay.dart';
import '../../../domain/entities/essay_submission.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/essay/essay_bloc.dart';
import '../../blocs/essay/essay_event.dart';
import '../../blocs/essay/essay_state.dart';
import '../../widgets/file_picker_widget.dart';
import '../../../services/file_service.dart';

class EssaySubmitPage extends StatefulWidget {
  final Essay essay;

  const EssaySubmitPage({super.key, required this.essay});

  @override
  State<EssaySubmitPage> createState() => _EssaySubmitPageState();
}

class _EssaySubmitPageState extends State<EssaySubmitPage> {
  final _answerCtrl = TextEditingController();
  String? _attachmentPath;
  bool _isSubmitting = false;

  Future<void> _submit() async {
    final deadline = widget.essay.deadline != null ? DateTime.parse(widget.essay.deadline!) : null;
    if (deadline != null && DateTime.now().isAfter(deadline)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Submission failed: The deadline has passed.'), backgroundColor: Colors.red),
      );
      return;
    }

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) return;

    if (_answerCtrl.text.isEmpty && _attachmentPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide answer text or attachment')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      String? savedPath;
      if (_attachmentPath != null) {
        final fileService = context.read<FileService>();
        savedPath = await fileService.saveFile(_attachmentPath!, 'submissions');
      }

      final submission = EssaySubmission(
        essayId: widget.essay.id!,
        siswaId: authState.user.id!,
        answerText: _answerCtrl.text,
        attachmentPath: savedPath,
        submittedAt: DateTime.now().toIso8601String(),
      );

      if (mounted) {
        context.read<EssayBloc>().add(SubmitEssayEvent(submission));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final deadline = widget.essay.deadline != null ? DateTime.parse(widget.essay.deadline!) : null;
    final isExpired = deadline != null && DateTime.now().isAfter(deadline);

    return Scaffold(
      appBar: AppBar(title: Text(widget.essay.title)),
      body: BlocListener<EssayBloc, EssayState>(
        listener: (context, state) {
          if (state is EssayOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Essay Submitted!')),
            );
            Navigator.pop(context);
          } else if (state is EssayFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
            setState(() => _isSubmitting = false);
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (deadline != null) ...[
                Text(
                  'Deadline: ${deadline.toString().split('.')[0]}',
                  style: TextStyle(color: isExpired ? Colors.red : Colors.blue, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
              ],
              Text(widget.essay.description ?? '', style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 24),
              TextFormField(
                controller: _answerCtrl,
                enabled: !isExpired,
                decoration: const InputDecoration(
                  labelText: 'Your Answer',
                  border: OutlineInputBorder(),
                ),
                maxLines: 6,
              ),
              const SizedBox(height: 16),
              if (!isExpired)
                FilePickerWidget(
                  label: 'Attachment (Max 5MB)',
                  type: FileType.any,
                  maxSizeMB: 5,
                  onFilePicked: (path) => _attachmentPath = path,
                ),
              const SizedBox(height: 32),
              if (isExpired)
                const Center(child: Text('SUBMISSION CLOSED', style: TextStyle(color: Colors.red, fontSize: 18, fontWeight: FontWeight.bold)))
              else
                _isSubmitting
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _submit,
                          child: const Text('Submit'),
                        ),
                      ),
            ],
          ),
        ),
      ),
    );
  }
}
