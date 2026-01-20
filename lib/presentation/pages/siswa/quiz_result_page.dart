import 'package:flutter/material.dart';

class QuizResultPage extends StatelessWidget {
  final double score;

  const QuizResultPage({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 100, color: Colors.green),
            const SizedBox(height: 24),
            const Text(
              'Quiz Submitted!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Your Score: ${score.toStringAsFixed(1)}',
              style: const TextStyle(fontSize: 32, color: Colors.blue),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Back to list
              },
              child: const Text('Back to List'),
            ),
          ],
        ),
      ),
    );
  }
}
