/// Mock de autenticação para testes
/// Remove quando integrar com backend real

class MockAuthService {
  static const _mockUsers = {
    'lucas@agiu.edu': '123456',
    'ana@agiu.edu': '123456',
    'carlos@agiu.edu': '123456',
    'mariana@agiu.edu': '123456',
    'joao@agiu.edu': '123456',
  };

  /// Valida credenciais mockadas
  static Future<AuthResult> login(String email, String password) async {
    // Simula delay de rede
    await Future.delayed(const Duration(seconds: 2));

    final trimmedEmail = email.trim().toLowerCase();

    if (!_mockUsers.containsKey(trimmedEmail)) {
      return AuthResult(
        success: false,
        error: 'Usuário não encontrado',
      );
    }

    if (_mockUsers[trimmedEmail] != password) {
      return AuthResult(
        success: false,
        error: 'Senha incorreta',
      );
    }

    return AuthResult(
      success: true,
      token: 'mock_jwt_token_$trimmedEmail',
      user: MockUser(
        email: trimmedEmail,
        name: _getUserName(trimmedEmail),
      ),
    );
  }

  static String _getUserName(String email) {
    return switch (email) {
      'lucas@agiu.edu' => 'Lucas Taborda',
      'ana@agiu.edu' => 'Ana Silva',
      'carlos@agiu.edu' => 'Carlos Mendes',
      'mariana@agiu.edu' => 'Mariana Costa',
      'joao@agiu.edu' => 'João Souza',
      _ => 'Usuário',
    };
  }
}

class AuthResult {
  final bool success;
  final String? error;
  final String? token;
  final MockUser? user;

  AuthResult({
    required this.success,
    this.error,
    this.token,
    this.user,
  });
}

class MockUser {
  final String email;
  final String name;

  MockUser({
    required this.email,
    required this.name,
  });
}
