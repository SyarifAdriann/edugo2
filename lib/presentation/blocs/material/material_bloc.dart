import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/material_repository.dart';
import 'material_event.dart';
import 'material_state.dart';

class MaterialBloc extends Bloc<MaterialEvent, MaterialState> {
  final MaterialRepository repository;

  MaterialBloc({required this.repository}) : super(MaterialInitial()) {
    on<LoadMaterials>(_onLoadMaterials);
    on<CreateMaterial>(_onCreateMaterial);
    on<DeleteMaterial>(_onDeleteMaterial);
  }

  Future<void> _onLoadMaterials(LoadMaterials event, Emitter<MaterialState> emit) async {
    emit(MaterialLoading());
    try {
      final materials = event.guruId != null
          ? await repository.getMaterialsByGuru(event.guruId!)
          : await repository.getMaterials(subject: event.subject);
      emit(MaterialLoaded(materials));
    } catch (e) {
      emit(MaterialFailure(e.toString()));
    }
  }

  Future<void> _onCreateMaterial(CreateMaterial event, Emitter<MaterialState> emit) async {
    emit(MaterialLoading());
    try {
      await repository.createMaterial(event.material);
      emit(MaterialOperationSuccess());
    } catch (e) {
      emit(MaterialFailure(e.toString()));
    }
  }

  Future<void> _onDeleteMaterial(DeleteMaterial event, Emitter<MaterialState> emit) async {
    emit(MaterialLoading());
    try {
      await repository.deleteMaterial(event.id);
      emit(MaterialOperationSuccess());
    } catch (e) {
      emit(MaterialFailure(e.toString()));
    }
  }
}