import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/essay.dart';
import '../../../domain/entities/essay_submission.dart';
import '../../blocs/essay/essay_bloc.dart';
import '../../blocs/essay/essay_event.dart';
import '../../blocs/essay/essay_state.dart';
import '../../../services/file_service.dart';

class EssayGradingPage extends StatefulWidget {
  final Essay essay;

  const EssayGradingPage({super.key, required this.essay});

  @override
  State<EssayGradingPage> createState() => _EssayGradingPageState();
}

class _EssayGradingPageState extends State<EssayGradingPage> {
  @override
  void initState() {
    super.initState();
    _loadSubmissions();
  }

  void _loadSubmissions() {
    context.read<EssayBloc>().add(LoadSubmissions(widget.essay.id!));
  }

  void _showGradeDialog(EssaySubmission submission) {
    final scoreCtrl = TextEditingController(text: submission.score?.toString() ?? '');
    final feedbackCtrl = TextEditingController(text: submission.feedback ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Grade Submission'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (submission.answerText != null) ...[
              const Text('Answer:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(submission.answerText!, maxLines: 3, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 8),
            ],
            if (submission.attachmentPath != null)
              ElevatedButton.icon(
                onPressed: () {
                  context.read<FileService>().openLocalFile(submission.attachmentPath!);
                },
                icon: const Icon(Icons.attach_file),
                label: const Text('Open Attachment'),
              ),
            const Divider(),
            TextField(
              controller: scoreCtrl,
              decoration: const InputDecoration(labelText: 'Score (0-100)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: feedbackCtrl,
              decoration: const InputDecoration(labelText: 'Feedback'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final score = double.tryParse(scoreCtrl.text);
              if (score == null) return;
              context.read<EssayBloc>().add(
                    GradeSubmissionEvent(
                      submission.id!,
                      score,
                      feedbackCtrl.text,
                    ),
                  );
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Grading: ${widget.essay.title}')),
      body: BlocListener<EssayBloc, EssayState>(
        listener: (context, state) {
          if (state is EssayOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Graded Successfully')),
            );
            _loadSubmissions();
          }
        },
        child: BlocBuilder<EssayBloc, EssayState>(
          builder: (context, state) {
            if (state is EssayLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is EssaySubmissionsLoaded) {
              if (state.submissions.isEmpty) {
                return const Center(child: Text('No submissions yet.'));
              }
              return ListView.builder(
                itemCount: state.submissions.length,
                itemBuilder: (context, index) {
                  final sub = state.submissions[index];
                  final isGraded = sub.gradedAt != null;
                  return ListTile(
                    title: Text('Student ID: ${sub.siswaId}'), // Ideally fetch name
                    subtitle: Text(isGraded
                        ? 'Score: ${sub.score} | Feedback: ${sub.feedback}'
                        : 'Not Graded'),
                    trailing: isGraded
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : const Icon(Icons.pending, color: Colors.orange),
                    onTap: () => _showGradeDialog(sub),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
