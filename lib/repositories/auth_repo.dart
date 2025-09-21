import 'package:firebase_auth/firebase_auth.dart';

abstract class IAuthRepository {
  Future<User?> login(String email, String password);
  Future<void> logout();
  User? getCurrentUser();
}

class AuthRepo implements IAuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<User?> login(String email, String password) async {
    final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email, password: password);
    return userCredential.user;
  }

  @override
  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }

  @override
  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }
}
