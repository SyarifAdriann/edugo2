import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/question.dart';
import '../../../domain/entities/quiz.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/quiz/quiz_bloc.dart';
import '../../blocs/quiz/quiz_event.dart';
import '../../blocs/quiz/quiz_state.dart';
import 'question_dialog.dart';

class QuizFormPage extends StatefulWidget {
  const QuizFormPage({super.key});

  @override
  State<QuizFormPage> createState() => _QuizFormPageState();
}

class _QuizFormPageState extends State<QuizFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _durationCtrl = TextEditingController();
  DateTime? _selectedDeadline;
  final List<Question> _questions = [];

  void _addQuestion() async {
    final Question? result = await showDialog(
      context: context,
      builder: (_) => const QuestionDialog(),
    );

    if (result != null) {
      setState(() {
        _questions.add(result);
      });
    }
  }

  Future<void> _pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null) return;

    if (!mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 23, minute: 59),
    );
    if (time == null) return;

    setState(() {
      _selectedDeadline = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) return;

    if (_questions.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Minimum 10 questions required')),
      );
      return;
    }

    if (_selectedDeadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a deadline')),
      );
      return;
    }

    // Auto-weighting logic
    final double weightPerQuestion = 100.0 / _questions.length;
    final weightedQuestions = _questions.map((q) => Question(
      id: q.id,
      quizId: q.quizId,
      questionText: q.questionText,
      optionA: q.optionA,
      optionB: q.optionB,
      optionC: q.optionC,
      optionD: q.optionD,
      correctOption: q.correctOption,
      weight: weightPerQuestion,
    )).toList();

    final quiz = Quiz(
      title: _titleCtrl.text,
      subject: authState.user.subject ?? 'General',
      durationMinutes: int.parse(_durationCtrl.text),
      deadline: _selectedDeadline?.toIso8601String(),
      guruId: authState.user.id!,
      createdAt: DateTime.now().toIso8601String(),
      questions: weightedQuestions,
    );

    context.read<QuizBloc>().add(CreateQuizEvent(quiz));
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final subject = authState is AuthAuthenticated ? (authState.user.subject ?? 'General') : 'General';

    return Scaffold(
      appBar: AppBar(title: const Text('Create Quiz')),
      body: BlocListener<QuizBloc, QuizState>(
        listener: (context, state) {
          if (state is QuizOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Quiz Created!')),
            );
            Navigator.pop(context);
          } else if (state is QuizFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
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
                  controller: _titleCtrl,
                  decoration: const InputDecoration(labelText: 'Quiz Title'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _durationCtrl,
                  decoration: const InputDecoration(labelText: 'Duration (minutes)'),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: const Text('Deadline'),
                  subtitle: Text(_selectedDeadline == null ? 'Not set' : _selectedDeadline.toString()),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: _pickDeadline,
                  shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade400), borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Questions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ElevatedButton.icon(
                      onPressed: _addQuestion,
                      icon: const Icon(Icons.add),
                      label: const Text('Add Question'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Count: ${_questions.length} (Min 10)'),
                if (_questions.isNotEmpty)
                  Text('Auto-Weight: ${(100.0 / _questions.length).toStringAsFixed(2)} per question'),
                const Divider(),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _questions.length,
                  itemBuilder: (context, index) {
                    final q = _questions[index];
                    return ListTile(
                      title: Text(q.questionText),
                      subtitle: Text('Correct: ${q.correctOption}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => setState(() => _questions.removeAt(index)),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Save Quiz'),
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