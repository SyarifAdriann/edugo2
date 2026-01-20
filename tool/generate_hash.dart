import 'package:bcrypt/bcrypt.dart';

void main() {
  final hash = BCrypt.hashpw('admin123', BCrypt.gensalt());
  print(hash);
}