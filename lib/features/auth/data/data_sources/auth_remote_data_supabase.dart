import 'package:emoria_anki_like/core/error/exceptions.dart';
import 'package:emoria_anki_like/features/auth/data/model/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> signUpWitEmailPassword({
    required String email,
    required String password,
  });
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  });
  Future<UserModel> getCurrentUser();
  Future<UserModel> getUserById({required String userId});
  Future<UserModel> updateName({required String name});
  Future<void> logout();
}

//implementation of the remote data source

class AuthRemoteDataSourceImp implements AuthRemoteDataSource {
  final SupabaseClient supabaseCliente;
  AuthRemoteDataSourceImp(this.supabaseCliente);

  @override
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseCliente.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final userId = response.user?.id ?? response.session?.user.id;
      if (userId == null) {
        throw ServerException('Login response invalid');
      }

      return UserModel.fromJson(response.user!.toJson());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final user = supabaseCliente.auth.currentUser;

      if (user == null) {
        throw ServerException('No user is currently logged in.');
      }

      return UserModel.fromJson(user.toJson());
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWitEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseCliente.auth.signUp(
        email: email,
        password: password,
      );

      final userId = response.user?.id ?? response.session?.user.id;
      if (userId == null) {
        throw ServerException('Signup response did not contain user data.');
      }

      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> getUserById({required String userId}) async {
    try {
      final user = await getCurrentUser();

      if (user.userID != userId) {
        throw ServerException('Requested user does not match current session.');
      }

      return user;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<void> logout() async {
    try{
    await supabaseCliente.auth.signOut();
    }catch(e){
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> updateName({required String name}) async {
    try {
      final response = await supabaseCliente.auth.updateUser(
        UserAttributes(
          data: {'name': name},
        ),
      );

      if (response.user == null) {
        throw ServerException('Failed to update user name');
      }

      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
