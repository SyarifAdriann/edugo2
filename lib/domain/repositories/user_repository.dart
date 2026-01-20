import '../entities/user.dart';

abstract class UserRepository {
  Future<User?> getUserByUsername(String username);
  Future<void> createUser(User user);
  Future<List<User>> getAllUsers();
  Future<void> updateUser(User user);
  Future<void> deleteUser(int id);
}