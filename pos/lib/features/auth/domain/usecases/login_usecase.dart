import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/auth/domain/entities/user_entity.dart';
import 'package:pos/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, UserEntity>> execute({
    required String uniqueId,
    required String email,
    required String password,
  }) {
    return repository.login(
      uniqueId: uniqueId,
      email: email,
      password: password,
    );
  }
}
