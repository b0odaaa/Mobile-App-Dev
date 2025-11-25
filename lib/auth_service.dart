class User {
  final String username;
  final String password;

  User(this.username, this.password);
}

class AuthService {
  final List<User> _users = [];

  Future<User?> signUp(String username, String password) async {
    if (_users.any((user) => user.username == username)) {
      return null; // Username already exists
    }
    final user = User(username, password);
    _users.add(user);
    return user;
  }

  Future<User?> signIn(String username, String password) async {
    try {
      final user = _users.firstWhere(
        (user) => user.username == username && user.password == password,
      );
      return user;
    } catch (e) {
      return null; // User not found
    }
  }
}
