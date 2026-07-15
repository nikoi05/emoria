import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';



class LogoutUser implements UseCase<void, void>{
  final AuthRepository authrepo;
  const LogoutUser(this.authrepo);
  @override
  Future<Either<Failure, void>> call(void param)  async {
   return await authrepo.logOut();
  }
}
