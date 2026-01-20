import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int? id;
  final String username;
  final String passwordHash;
  final String role;
  final String fullName;
  final String? subject;
  final String createdAt;

  const User({
    this.id,
    required this.username,
    required this.passwordHash,
    required this.role,
    required this.fullName,
    this.subject,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, username, role, fullName, subject, createdAt];
}