import 'package:edugo_app/domain/entities/attempt.dart';
import 'package:edugo_app/domain/entities/question.dart';
import 'package:edugo_app/domain/entities/quiz.dart';
import 'package:edugo_app/domain/repositories/quiz_repository.dart';
import 'package:edugo_app/domain/usecases/submit_quiz_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockQuizRepository extends Mock implements QuizRepository {}

void main() {
  late MockQuizRepository mockRepo;
  late SubmitQuizUseCase useCase;

  setUp(() {
    mockRepo = MockQuizRepository();
    useCase = SubmitQuizUseCase(mockRepo);
    registerFallbackValue(const QuizAttempt(quizId: 0, siswaId: 0, score: 0, submittedAt: ''));
  });

  test('should calculate score correctly', () async {
    // Arrange
    const questions = [
      Question(
        id: 1,
        quizId: 1,
        questionText: 'Q1',
        optionA: 'A',
        optionB: 'B',
        optionC: 'C',
        optionD: 'D',
        correctOption: 'A',
        weight: 50.0,
      ),
      Question(
        id: 2,
        quizId: 1,
        questionText: 'Q2',
        optionA: 'A',
        optionB: 'B',
        optionC: 'C',
        optionD: 'D',
        correctOption: 'B',
        weight: 50.0,
      ),
    ];

    const quiz = Quiz(
      id: 1,
      title: 'Test Quiz',
      subject: 'IPA',
      durationMinutes: 10,
      guruId: 1,
      createdAt: '2023-01-01',
      questions: questions,
    );

    final answers = {
      1: 'A', // Correct
      2: 'A', // Incorrect
    };

    when(() => mockRepo.submitAttempt(any(), any())).thenAnswer((_) async {});

    // Act
    final score = await useCase(quiz, 1, answers);

    // Assert
    expect(score, 50.0);
    verify(() => mockRepo.submitAttempt(any(), any())).called(1);
  });
}