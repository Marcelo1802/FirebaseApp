import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Stream de mudanças no estado de autenticação
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Usuário atual
  User? get currentUser => _auth.currentUser;

  // Verificar se usuário está logado
  bool get isLoggedIn => _auth.currentUser != null;

  // Login com email e senha
  Future<String?> signInWithEmailAndPassword(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null; // Sucesso
    } on FirebaseAuthException catch (e) {
      // Retorna mensagem de erro amigável
      switch (e.code) {
        case 'user-not-found':
          return 'Nenhum usuário encontrado com este email.';
        case 'wrong-password':
          return 'Senha incorreta.';
        case 'invalid-email':
          return 'Email inválido.';
        case 'user-disabled':
          return 'Esta conta foi desabilitada.';
        case 'too-many-requests':
          return 'Muitas tentativas. Tente novamente mais tarde.';
        case 'operation-not-allowed':
          return 'Operação não permitida.';
        default:
          return e.message ?? 'Erro ao fazer login. Tente novamente.';
      }
    } catch (e) {
      return 'Erro inesperado. Tente novamente.';
    }
  }

  // Criar conta com email e senha
  Future<String?> createUserWithEmailAndPassword(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null; // Sucesso
    } on FirebaseAuthException catch (e) {
      // Retorna mensagem de erro amigável
      switch (e.code) {
        case 'weak-password':
          return 'A senha é muito fraca. Use uma senha mais forte.';
        case 'email-already-in-use':
          return 'Este email já está cadastrado.';
        case 'invalid-email':
          return 'Email inválido.';
        case 'operation-not-allowed':
          return 'Operação não permitida.';
        default:
          return e.message ?? 'Erro ao criar conta. Tente novamente.';
      }
    } catch (e) {
      return 'Erro inesperado. Tente novamente.';
    }
  }

  // Enviar email de recuperação de senha
  Future<String?> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return null; // Sucesso
    } on FirebaseAuthException catch (e) {
      // Retorna mensagem de erro amigável
      switch (e.code) {
        case 'user-not-found':
          return 'Nenhum usuário encontrado com este email.';
        case 'invalid-email':
          return 'Email inválido.';
        default:
          return e.message ?? 'Erro ao enviar email. Tente novamente.';
      }
    } catch (e) {
      return 'Erro inesperado. Tente novamente.';
    }
  }

  // Fazer logout
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
