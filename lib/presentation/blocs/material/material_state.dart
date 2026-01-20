import 'package:equatable/equatable.dart';
import '../../../domain/entities/material.dart';

abstract class MaterialState extends Equatable {
  const MaterialState();
  @override
  List<Object?> get props => [];
}

class MaterialInitial extends MaterialState {}

class MaterialLoading extends MaterialState {}

class MaterialLoaded extends MaterialState {
  final List<MaterialEntity> materials;
  const MaterialLoaded(this.materials);
  @override
  List<Object?> get props => [materials];
}

class MaterialOperationSuccess extends MaterialState {}

class MaterialFailure extends MaterialState {
  final String message;
  const MaterialFailure(this.message);
  @override
  List<Object?> get props => [message];
}
