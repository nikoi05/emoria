import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';
import 'package:emoria_anki_like/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class CurrentUser implements UseCase<User, NoParams> {
  final AuthRepository authrepo;
  const CurrentUser(this.authrepo);

  @override
  Future<Either<Failure, User>> call(NoParams param) async {
    return await authrepo.getCurrentUser();
  }
}

class NoParams {}
