import 'package:firebase_auth/firebase_auth.dart';

class AuthServicesClass {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  static Future<UserCredential> loginUseingEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return UserCredential;
    } on FirebaseAuthException catch (e) {
      // print("object: ${e.massage}");
      throw Exception(e.message);
    }
  }

  // static Future<UserCredential> sighninUseingEmailAndPassword() {}
}
