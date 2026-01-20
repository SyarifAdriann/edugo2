import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/quiz/quiz_bloc.dart';
import '../../blocs/quiz/quiz_event.dart';
import '../../blocs/quiz/quiz_state.dart';
import '../../blocs/timer/timer_bloc.dart';
import '../../blocs/timer/timer_event.dart';
import '../../blocs/timer/timer_state.dart';
import 'quiz_result_page.dart';
import '../../../domain/entities/quiz.dart';

class QuizTakePage extends StatefulWidget {
  final int quizId;

  const QuizTakePage({super.key, required this.quizId});

  @override
  State<QuizTakePage> createState() => _QuizTakePageState();
}

class _QuizTakePageState extends State<QuizTakePage> {
  final Map<int, String> _answers = {};
  late TimerBloc _timerBloc;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _timerBloc = TimerBloc();
    context.read<QuizBloc>().add(LoadQuizDetail(widget.quizId));
  }

  @override
  void dispose() {
    _timerBloc.close();
    super.dispose();
  }

  void _submit(Quiz quiz) {
    if (_isSubmitting) return;
    _isSubmitting = true;

    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<QuizBloc>().add(
            SubmitQuizEvent(
              quiz: quiz,
              answers: _answers,
              siswaId: authState.user.id!,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<QuizBloc, QuizState>(
      listener: (context, state) {
        if (state is QuizOperationSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => QuizResultPage(score: state.score ?? 0.0),
            ),
          );
        } else if (state is QuizDetailLoaded) {
          // Check deadline
          final deadline = state.quiz.deadline != null ? DateTime.parse(state.quiz.deadline!) : null;
          if (deadline != null && DateTime.now().isAfter(deadline)) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('This quiz has expired and cannot be taken.')),
            );
            Navigator.pop(context);
            return;
          }
          _timerBloc.add(StartTimer(state.quiz.durationMinutes * 60));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Take Quiz')),
        body: BlocBuilder<QuizBloc, QuizState>(
          builder: (context, state) {
            if (state is QuizLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is QuizDetailLoaded) {
              final quiz = state.quiz;
              return BlocProvider.value(
                value: _timerBloc,
                child: Column(
                  children: [
                    _buildTimerBar(quiz),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: quiz.questions?.length ?? 0,
                        itemBuilder: (context, index) {
                          final question = quiz.questions![index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 16),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Q${index + 1}: ${question.questionText}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  _buildOption(question.id!, 'A', question.optionA),
                                  _buildOption(question.id!, 'B', question.optionB),
                                  _buildOption(question.id!, 'C', question.optionC),
                                  _buildOption(question.id!, 'D', question.optionD),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => _submit(quiz),
                          child: const Text('Submit Quiz'),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildTimerBar(Quiz quiz) {
    return BlocListener<TimerBloc, TimerState>(
      listener: (context, state) {
        if (state is TimerRunComplete) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Time is up! Submitting...')),
          );
          _submit(quiz);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.blue.shade100,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer),
            const SizedBox(width: 8),
            BlocBuilder<TimerBloc, TimerState>(
              builder: (context, state) {
                final duration = state.duration;
                final minutes = (duration / 60).floor();
                final seconds = duration % 60;
                return Text(
                  '$minutes:${seconds.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(int questionId, String optionKey, String text) {
    return RadioListTile<String>(
      title: Text('$optionKey. $text'),
      value: optionKey,
      groupValue: _answers[questionId],
      onChanged: (val) {
        setState(() {
          _answers[questionId] = val!;
        });
      },
    );
  }
}