import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    super.id,
    required super.username,
    required super.passwordHash,
    required super.role,
    required super.fullName,
    super.subject,
    required super.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      passwordHash: json['password_hash'],
      role: json['role'],
      fullName: json['full_name'],
      subject: json['subject'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'password_hash': passwordHash,
      'role': role,
      'full_name': fullName,
      'subject': subject,
      'created_at': createdAt,
    };
  }
}