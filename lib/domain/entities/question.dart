import 'package:equatable/equatable.dart';

class Question extends Equatable {
  final int? id;
  final int? quizId;
  final String questionText;
  final String optionA;
  final String optionB;
  final String optionC;
  final String optionD;
  final String correctOption;
  final double weight;

  const Question({
    this.id,
    this.quizId,
    required this.questionText,
    required this.optionA,
    required this.optionB,
    required this.optionC,
    required this.optionD,
    required this.correctOption,
    required this.weight,
  });

  @override
  List<Object?> get props => [
        id,
        quizId,
        questionText,
        optionA,
        optionB,
        optionC,
        optionD,
        correctOption,
        weight,
      ];
}