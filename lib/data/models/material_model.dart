import '../../domain/entities/material.dart';

class MaterialModel extends MaterialEntity {
  const MaterialModel({
    super.id,
    required super.title,
    super.description,
    required super.subject,
    super.textContent,
    super.imagePath,
    super.pdfPath,
    super.videoPath,
    required super.guruId,
    required super.createdAt,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) {
    return MaterialModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      subject: json['subject'] ?? 'General', // Fallback for old data if any
      textContent: json['text_content'],
      imagePath: json['image_path'],
      pdfPath: json['pdf_path'],
      videoPath: json['video_path'],
      guruId: json['guru_id'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'subject': subject,
      'text_content': textContent,
      'image_path': imagePath,
      'pdf_path': pdfPath,
      'video_path': videoPath,
      'guru_id': guruId,
      'created_at': createdAt,
    };
  }
}