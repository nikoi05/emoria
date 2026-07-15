import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';
import 'package:emoria_anki_like/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class UpdateName {
  final AuthRepository authrepo;
  const UpdateName(this.authrepo);

  Future<Either<Failure, User>> call({required String name}) async {
    return await authrepo.updateName(name: name);
  }
}
