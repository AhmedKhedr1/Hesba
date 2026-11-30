// ignore_for_file: empty_catches

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hesba/Core/errors/exceptions.dart';
import 'package:hesba/Core/errors/failures.dart';
import 'package:hesba/generated/l10n.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      try {
        await credential.user!.updateDisplayName(name);
        await credential.user!.reload();
      } on Exception {}
      return _auth.currentUser!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw CustomException(message: S.current.weakPassword);
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(message: S.current.emailAlreadyInUse);
      } else if (e.code == 'network-request-failed') {
        throw CustomException(message: S.current.networkRequestFailed);
      }
      throw CustomException(message: S.current.unknownError);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw CustomException(message: S.current.userNotFound);
      } else if (e.code == 'wrong-password') {
        throw CustomException(message: S.current.wrongPassword);
      }
      throw CustomException(message: S.current.unknownError);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  // Future<User> signInWithGoogle() async {
  //   try {
  //     final googleUser = await GoogleSignIn.instance.authenticate();

  //     final googleAuth = googleUser.authentication;

  //     final credential = GoogleAuthProvider.credential(
  //       idToken: googleAuth.idToken,
  //     );

  //     return (await _auth.signInWithCredential(credential)).user!;
  //   } on GoogleSignInException catch (e) {
  //     if (e.code == GoogleSignInExceptionCode.canceled) {
  //       throw const CancelledException();
  //     }
  //     throw CustomException(message: S.current.unknownError);
  //   } on FirebaseAuthException catch (e) {
  //     throw CustomException(message: (e.code));
  //   }
  // }
  Future<User> signInWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn.instance.authenticate();

      final googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      return (await _auth.signInWithCredential(credential)).user!;
    } on GoogleSignInException catch (e, stackTrace) {
      debugPrint('========== GOOGLE SIGN IN ERROR ==========');
      debugPrint('Code: ${e.code}');
      debugPrint('Description: ${e.description}');
      debugPrint('Exception: $e');
      debugPrintStack(stackTrace: stackTrace);
      debugPrint('==========================================');

      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const CancelledException();
      }

      rethrow;
    } on FirebaseAuthException catch (e, stackTrace) {
      debugPrint('========== FIREBASE AUTH ERROR ==========');
      debugPrint('Code: ${e.code}');
      debugPrint('Message: ${e.message}');
      debugPrint('Plugin: ${e.plugin}');
      debugPrint('Exception: $e');
      debugPrintStack(stackTrace: stackTrace);
      debugPrint('=========================================');

      rethrow;
    } catch (e, stackTrace) {
      debugPrint('========== UNKNOWN GOOGLE SIGN IN ERROR ==========');
      debugPrint('Type: ${e.runtimeType}');
      debugPrint('Error: $e');
      debugPrintStack(stackTrace: stackTrace);
      debugPrint('==================================================');

      rethrow;
    }
  }

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<void> signOut() async {
    await _auth.signOut();
    await GoogleSignIn.instance.signOut();
  }
}
