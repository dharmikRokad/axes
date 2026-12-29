import 'package:bcrypt/bcrypt.dart';

/// Hashes and verifies user passwords using BCrypt.
class PasswordService {
  /// Returns a salted BCrypt hash of [password].
  String hashPassword(String password) {
    return BCrypt.hashpw(password, BCrypt.gensalt());
  }

  /// Verifies [password] against a stored [hashedPassword].
  bool checkPassword(String password, String hashedPassword) {
    return BCrypt.checkpw(password, hashedPassword);
  }
}
