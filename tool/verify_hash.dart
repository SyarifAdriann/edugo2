import 'package:bcrypt/bcrypt.dart';

void main() {
  final password = 'admin123';
  final hash = BCrypt.hashpw(password, BCrypt.gensalt());
  print('New Hash: $hash');
  
  final check = BCrypt.checkpw(password, hash);
  print('Verification: $check');
}
