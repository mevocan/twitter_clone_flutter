class UserEntity {
  final String email;
  final String username;
  final String password;

  UserEntity({
    required this.email,
    required this.username,
    required this.password,
  }) {
    if (email.isEmpty ||
        !email.contains(
          RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'),
        ) ||
        username.isEmpty ||
        password.isEmpty) {
      throw Exception('Email, username, and password cannot be empty or invalid');
    }
    if (password.trim().length < 4) {
      throw Exception('Password must be at least 4 characters long');
    }
    if (username.trim().isEmpty) {
      throw Exception('Username must be a valid string');
    }

  }

  @override
  String toString() {
    return 'UserEntity(email: $email, username: $username, password: $password)';
  }
}
