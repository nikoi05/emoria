import 'package:emoria_anki_like/core/error/exceptions.dart';
import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/features/auth/data/data_sources/auth_remote_data_supabase.dart';
import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';
import 'package:emoria_anki_like/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

//implementation of the repository

class AuthRepoImp implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  const AuthRepoImp(this.authRemoteDataSource);

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await authRemoteDataSource.getCurrentUser();

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, User>> loginWithPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userlogin = await authRemoteDataSource.loginWithEmailPassword(
        email: email,
        password: password,
      );

      return right(userlogin);
    } on ServerException catch (e) {
      if(e.message.contains('invalid_credentials') || e.message.contains('400')){
        return left(Failure('Invalid email or password'));
      }
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, User>> signUpWithPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authRemoteDataSource.signUpWitEmailPassword(
        email: email,
        password: password,
      );

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
  
  @override
  Future<Either<Failure, void>> logOut()  async {
    try {
      await authRemoteDataSource.logout();
      return right(null);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, User>> updateName({required String name}) async {
    try {
      final user = await authRemoteDataSource.updateName(name: name);
      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}
