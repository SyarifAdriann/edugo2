import 'package:bcrypt/bcrypt.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class CreateUserUseCase {
  final UserRepository repository;

  CreateUserUseCase(this.repository);

  Future<void> call({
    required String username,
    required String password,
    required String role,
    required String fullName,
    String? subject,
  }) async {
    // Check uniqueness
    final existing = await repository.getUserByUsername(username);
    if (existing != null) {
      throw Exception('Username already exists');
    }

    final passwordHash = BCrypt.hashpw(password, BCrypt.gensalt());

    final newUser = User(
      username: username,
      passwordHash: passwordHash,
      role: role,
      fullName: fullName,
      subject: subject,
      createdAt: DateTime.now().toIso8601String(),
    );

    await repository.createUser(newUser);
  }
}