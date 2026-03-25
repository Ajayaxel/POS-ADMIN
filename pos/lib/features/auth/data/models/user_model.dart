import 'package:pos/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // The API structure from image: { success: true, token: "...", user: { id: 1, name: "...", email: "..." } }
    final userData = json['user'];
    return UserModel(
      id: userData['id'],
      name: userData['name'],
      email: userData['email'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': {'id': id, 'name': name, 'email': email},
    };
  }
}
