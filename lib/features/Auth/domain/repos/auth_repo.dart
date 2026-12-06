import 'package:dartz/dartz.dart';
import 'package:hesba/Core/errors/failures.dart';
import 'package:hesba/features/Auth/domain/entites/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  });

  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });
  Future<Either<Failure, UserEntity>> signInWithGoogle();

  Stream<UserEntity?> authStateChanges();
  Future<Either<Failure, Unit>> signOut();
  Future<Either<Failure, Unit>> deleteUser();
  Future<Either<Failure, Unit>> reauthenticateWithPassword({
    required String password,
  });

  Future<Either<Failure, Unit>> reauthenticateWithGoogle();
  List<String> getUserProviders();
}
