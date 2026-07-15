import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/current_user.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/login_usecase.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/user_sign_up.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/logout_user.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/update_name.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_bloc_event.dart';
part 'auth_bloc_state.dart';

class AuthBlocBloc extends Bloc<AuthBlocEvent, AuthBlocState> {
  final CurrentUser currentUser;
  final UserSignUp userSignUp;
  final UserLogin userLogin;
  final LogoutUser logoutUser;
  final UpdateName updateName;

  AuthBlocBloc({
    required this.currentUser,
    required this.userSignUp,
    required this.userLogin,
    required this.logoutUser,
    required this.updateName,
  }) : super(AuthBlocInitial()) {
    on<AuthGetCurrentUser>(_onAuthGetCurrentUser);
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthLogin>(_onAuthLogin);
    on<AuthLogout>(_onAuthLogout);
    on<AuthUpdateName>(_onAuthUpdateName);
  }

  Future<void> _onAuthGetCurrentUser(
    AuthGetCurrentUser event,
    Emitter<AuthBlocState> emit,
  ) async {
    final res = await currentUser(NoParams());

    res.fold((l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)));
  }

  Future<void> _onAuthSignUp(
    AuthSignUp event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(AuthLoading());

    final res = await userSignUp(
      UserSignUpParams(
        email: event.email,
        password: event.password,
      ),
    );

    res.fold((l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)));
  }

  Future<void> _onAuthLogin(
    AuthLogin event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(AuthLoading());

    final res = await userLogin(
      LoginParams(email: event.email, password: event.password),
    );

    res.fold((l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)));
  }
  Future<void> _onAuthLogout(
    AuthLogout event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(AuthLoading());

    final res = await logoutUser(NoParams());

    res.fold(
      (l) => emit(AuthFailure(l.message)),
      (r) => emit(AuthBlocInitial()), // Emit initial state on successful logout
    );
  }

  Future<void> _onAuthUpdateName(
    AuthUpdateName event,
    Emitter<AuthBlocState> emit,
  ) async {
    final res = await updateName(name: event.name);

    res.fold(
      (l) => emit(AuthFailure(l.message)),
      (r) {
        // Preserve the current state type but with updated user
        emit(AuthSuccess(r));
      },
    );
  }
}
