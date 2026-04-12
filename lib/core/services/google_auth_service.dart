import 'package:google_sign_in/google_sign_in.dart';

/// Serviço de autenticação com Google
class GoogleAuthService {
  static final _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );

  /// Fazer login com Google
  static Future<GoogleAuthResult> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // Usuário cancelou o login
        return GoogleAuthResult(
          success: false,
          error: 'Login cancelado pelo usuário',
        );
      }

      // Obter autenticação
      final googleAuth = await googleUser.authentication;

      return GoogleAuthResult(
        success: true,
        user: GoogleUserData(
          id: googleUser.id,
          email: googleUser.email,
          displayName: googleUser.displayName ?? 'Usuário',
          photoUrl: googleUser.photoUrl,
        ),
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );
    } catch (error) {
      return GoogleAuthResult(
        success: false,
        error: 'Erro ao fazer login com Google: $error',
      );
    }
  }

  /// Fazer logout com Google
  static Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (error) {
      print('Erro ao fazer logout do Google: $error');
    }
  }

  /// Verificar se usuário está logado
  static Future<GoogleSignInAccount?> getCurrentUser() async {
    return _googleSignIn.currentUser;
  }

  /// Verificar status de login silencioso (sem UI)
  static Future<bool> isSignedIn() async {
    return _googleSignIn.isSignedIn();
  }
}

class GoogleAuthResult {
  final bool success;
  final String? error;
  final GoogleUserData? user;
  final String? idToken;
  final String? accessToken;

  GoogleAuthResult({
    required this.success,
    this.error,
    this.user,
    this.idToken,
    this.accessToken,
  });
}

class GoogleUserData {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;

  GoogleUserData({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
  });
}
