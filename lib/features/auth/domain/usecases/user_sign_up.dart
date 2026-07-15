import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';
import 'package:emoria_anki_like/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';


class UserSignUp implements UseCase<User, UserSignUpParams>{
  final AuthRepository authrepo;
  const UserSignUp(this.authrepo);
  @override
  Future<Either<Failure, User>> call(UserSignUpParams param)  async {
   return await authrepo.signUpWithPassword(
    email: param.email,
    password: param.password);
  }

}

class UserSignUpParams{
  final String email;
  final String password;

  UserSignUpParams(
    {required this.email, 
    required this.password, 
    });
}