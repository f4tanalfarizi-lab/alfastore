import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find<AuthService>();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final user = Rxn<User>();

  String? redirectRoute;
  dynamic redirectArguments;

  bool get isLoggedIn => user.value != null;
  String get email => user.value?.email ?? '';
  String get uid => user.value?.uid ?? '';

  @override
  void onInit() {
    super.onInit();
    user.value = _auth.currentUser;
    user.bindStream(_auth.authStateChanges());
  }

  Future<void> register(String email, String password) async {
    await _auth.createUserWithEmailAndPassword(email: email.trim(), password: password);
    user.value = _auth.currentUser;
  }

  Future<void> login(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
    user.value = _auth.currentUser;
  }

  Future<void> logout() async {
    await _auth.signOut();
    redirectRoute = null;
    redirectArguments = null;
    user.value = null;
  }

  static String errorMessage(Object error) {
    if (error is! FirebaseAuthException) return 'Terjadi kesalahan. Silakan coba lagi.';
    switch (error.code) {
      case 'email-already-in-use':
        return 'Email ini sudah terdaftar. Silakan masuk.';
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return 'Email atau kata sandi salah.';
      case 'weak-password':
        return 'Kata sandi terlalu lemah.';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi nanti.';
      default:
        return error.message ?? 'Autentikasi gagal.';
    }
  }
}
