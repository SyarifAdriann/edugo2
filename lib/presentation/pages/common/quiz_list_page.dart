import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/quiz/quiz_bloc.dart';
import '../../blocs/quiz/quiz_event.dart';
import '../../blocs/quiz/quiz_state.dart';
import '../guru/quiz_form_page.dart';
import '../siswa/quiz_take_page.dart';

class QuizListPage extends StatefulWidget {
  final bool isGuru;
  final String? subject; // Added subject

  const QuizListPage({super.key, required this.isGuru, this.subject});

  @override
  State<QuizListPage> createState() => _QuizListPageState();
}

class _QuizListPageState extends State<QuizListPage> {
  @override
  void initState() {
    super.initState();
    _loadQuizzes();
  }

  @override
  void didUpdateWidget(QuizListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.subject != widget.subject) {
      _loadQuizzes();
    }
  }

  void _loadQuizzes() {
    context.read<QuizBloc>().add(LoadQuizzes(subject: widget.subject));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.subject ?? 'Quizzes')),
      floatingActionButton: widget.isGuru
          ? FloatingActionButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const QuizFormPage()),
                );
                _loadQuizzes();
              },
              child: const Icon(Icons.add),
            )
          : null,
      body: BlocBuilder<QuizBloc, QuizState>(
        builder: (context, state) {
          if (state is QuizLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is QuizFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}'),
                  ElevatedButton(
                    onPressed: _loadQuizzes,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          if (state is QuizListLoaded) {
            if (state.quizzes.isEmpty) {
              return const Center(child: Text('No quizzes found.'));
            }
            return ListView.builder(
              itemCount: state.quizzes.length,
              itemBuilder: (context, index) {
                final quiz = state.quizzes[index];
                final deadline = quiz.deadline != null ? DateTime.parse(quiz.deadline!) : null;
                final isExpired = deadline != null && DateTime.now().isAfter(deadline);

                return ListTile(
                  title: Text(quiz.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${quiz.durationMinutes} minutes'),
                      if (deadline != null)
                        Text(
                          'Deadline: ${deadline.toString().split('.')[0]}',
                          style: TextStyle(color: isExpired ? Colors.red : Colors.grey),
                        ),
                    ],
                  ),
                  trailing: isExpired ? const Text('EXPIRED', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)) : null,
                  onTap: () {
                    if (!widget.isGuru) {
                      if (isExpired) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This quiz has expired')));
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuizTakePage(quizId: quiz.id!),
                        ),
                      );
                    }
                  },
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}