import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';
import 'package:emoria_anki_like/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';


class UserLogin implements UseCase<User, LoginParams>{
  final AuthRepository authrepo;
  const UserLogin(this.authrepo);
  @override
  Future<Either<Failure, User>> call(LoginParams param)  async {
    return await authrepo.loginWithPassword(
      email: param.email,
      password: param.password,
    );

}
}

class LoginParams{
  final String email;
  final String password;
  LoginParams(
    {required this.email, 
    required this.password, 
    });
}
