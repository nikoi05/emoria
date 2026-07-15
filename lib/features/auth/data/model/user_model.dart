import 'package:emoria_anki_like/features/auth/domain/entities/user.dart';

class UserModel extends User {
  UserModel({required super.email, required super.name, required super.userID});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final userMetadata = json['user_metadata'] as Map<String, dynamic>?;

    return UserModel(
      userID: json['id'] ?? '',
      name: userMetadata?['name'] ?? json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}
