import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final Rx<User?> currentUser = Rx<User?>(null);

  bool get isLoggedIn => currentUser.value != null;
  String get uid => currentUser.value?.uid ?? '';
  String get userEmail => currentUser.value?.email ?? '';
  String get displayName => currentUser.value?.displayName ?? '';

  @override
  void onInit() {
    super.onInit();
    currentUser.bindStream(_auth.authStateChanges());
  }

  Future<UserCredential> signInWithEmail(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<UserCredential> signUpWithEmail(
      String email, String password, String displayName) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await cred.user?.updateDisplayName(displayName);
    return cred;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<String> getIdToken() async {
    return await _auth.currentUser?.getIdToken() ?? '';
  }

  static String friendlyError(String code) {
    const map = {
      'user-not-found': 'No account found with this email.',
      'wrong-password': 'Incorrect password. Try again.',
      'email-already-in-use': 'This email is already registered.',
      'invalid-email': 'Please enter a valid email address.',
      'weak-password': 'Password must be at least 6 characters.',
      'network-request-failed': 'Network error. Check your connection.',
      'too-many-requests': 'Too many attempts. Try again later.',
      'invalid-credential': 'Invalid credentials. Please try again.',
    };
    return map[code] ?? 'Something went wrong. Please try again.';
  }
}