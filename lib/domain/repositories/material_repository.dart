import '../entities/material.dart';

abstract class MaterialRepository {
  Future<void> createMaterial(MaterialEntity material);
  Future<List<MaterialEntity>> getMaterials({String? subject});
  Future<List<MaterialEntity>> getMaterialsByGuru(int guruId);
  Future<MaterialEntity?> getMaterialById(int id);
  Future<void> deleteMaterial(int id);
}