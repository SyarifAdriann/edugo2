import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/essay_repository.dart';
import 'essay_event.dart';
import 'essay_state.dart';

class EssayBloc extends Bloc<EssayEvent, EssayState> {
  final EssayRepository repository;

  EssayBloc({required this.repository}) : super(EssayInitial()) {
    on<LoadEssays>(_onLoadEssays);
    on<CreateEssayEvent>(_onCreateEssay);
    on<SubmitEssayEvent>(_onSubmitEssay);
    on<LoadSubmissions>(_onLoadSubmissions);
    on<GradeSubmissionEvent>(_onGradeSubmission);
  }

  Future<void> _onLoadEssays(LoadEssays event, Emitter<EssayState> emit) async {
    emit(EssayLoading());
    try {
      final essays = await repository.getEssays(subject: event.subject);
      emit(EssayListLoaded(essays));
    } catch (e) {
      emit(EssayFailure(e.toString()));
    }
  }

  Future<void> _onCreateEssay(CreateEssayEvent event, Emitter<EssayState> emit) async {
    emit(EssayLoading());
    try {
      await repository.createEssay(event.essay);
      emit(EssayOperationSuccess());
    } catch (e) {
      emit(EssayFailure(e.toString()));
    }
  }

  Future<void> _onSubmitEssay(SubmitEssayEvent event, Emitter<EssayState> emit) async {
    emit(EssayLoading());
    try {
      await repository.submitEssay(event.submission);
      emit(EssayOperationSuccess());
    } catch (e) {
      emit(EssayFailure(e.toString()));
    }
  }

  Future<void> _onLoadSubmissions(LoadSubmissions event, Emitter<EssayState> emit) async {
    emit(EssayLoading());
    try {
      final submissions = await repository.getSubmissionsByEssay(event.essayId);
      emit(EssaySubmissionsLoaded(submissions));
    } catch (e) {
      emit(EssayFailure(e.toString()));
    }
  }

  Future<void> _onGradeSubmission(GradeSubmissionEvent event, Emitter<EssayState> emit) async {
    emit(EssayLoading());
    try {
      await repository.gradeSubmission(event.submissionId, event.score, event.feedback);
      emit(EssayOperationSuccess());
    } catch (e) {
      emit(EssayFailure(e.toString()));
    }
  }
}