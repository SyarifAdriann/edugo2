import 'package:equatable/equatable.dart';
import '../../../domain/entities/essay.dart';
import '../../../domain/entities/essay_submission.dart';

abstract class EssayState extends Equatable {
  const EssayState();
  @override
  List<Object?> get props => [];
}

class EssayInitial extends EssayState {}

class EssayLoading extends EssayState {}

class EssayListLoaded extends EssayState {
  final List<Essay> essays;
  const EssayListLoaded(this.essays);
  @override
  List<Object?> get props => [essays];
}

class EssaySubmissionsLoaded extends EssayState {
  final List<EssaySubmission> submissions;
  const EssaySubmissionsLoaded(this.submissions);
  @override
  List<Object?> get props => [submissions];
}

class EssayOperationSuccess extends EssayState {}

class EssayFailure extends EssayState {
  final String message;
  const EssayFailure(this.message);
  @override
  List<Object?> get props => [message];
}
