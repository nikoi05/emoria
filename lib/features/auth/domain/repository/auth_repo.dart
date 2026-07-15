import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, User>> signUpWithPassword({
    required String email,
    required String password,
  });
  Future<Either<Failure, User>> loginWithPassword({
    required String email,
    required String password,
  });
  Future<Either<Failure, User>> getCurrentUser();
  Future<Either<Failure, User>> updateName({required String name});
  Future<Either<Failure, void>> logOut();
}
