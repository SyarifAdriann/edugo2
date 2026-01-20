import 'package:equatable/equatable.dart';

class MaterialEntity extends Equatable {
  final int? id;
  final String title;
  final String? description;
  final String subject;
  final String? textContent;
  final String? imagePath;
  final String? pdfPath;
  final String? videoPath;
  final int guruId;
  final String createdAt;

  const MaterialEntity({
    this.id,
    required this.title,
    this.description,
    required this.subject,
    this.textContent,
    this.imagePath,
    this.pdfPath,
    this.videoPath,
    required this.guruId,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        subject,
        textContent,
        imagePath,
        pdfPath,
        videoPath,
        guruId,
        createdAt,
      ];
}