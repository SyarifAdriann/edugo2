import 'package:equatable/equatable.dart';
import '../../../domain/entities/material.dart';

abstract class MaterialEvent extends Equatable {
  const MaterialEvent();
  @override
  List<Object?> get props => [];
}

class LoadMaterials extends MaterialEvent {
  final int? guruId;
  final String? subject; // Added subject
  const LoadMaterials({this.guruId, this.subject});
  @override
  List<Object?> get props => [guruId, subject];
}

class CreateMaterial extends MaterialEvent {
  final MaterialEntity material;
  const CreateMaterial(this.material);
  @override
  List<Object?> get props => [material];
}

class DeleteMaterial extends MaterialEvent {
  final int id;
  const DeleteMaterial(this.id);
  @override
  List<Object?> get props => [id];
}