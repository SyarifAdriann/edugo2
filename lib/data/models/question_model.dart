import '../../domain/entities/question.dart';

class QuestionModel extends Question {
  const QuestionModel({
    super.id,
    super.quizId,
    required super.questionText,
    required super.optionA,
    required super.optionB,
    required super.optionC,
    required super.optionD,
    required super.correctOption,
    required super.weight,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      quizId: json['quiz_id'],
      questionText: json['question_text'],
      optionA: json['option_a'],
      optionB: json['option_b'],
      optionC: json['option_c'],
      optionD: json['option_d'],
      correctOption: json['correct_option'],
      weight: (json['weight'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quiz_id': quizId,
      'question_text': questionText,
      'option_a': optionA,
      'option_b': optionB,
      'option_c': optionC,
      'option_d': optionD,
      'correct_option': correctOption,
      'weight': weight,
    };
  }
}