import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/auth/domain/entities/organization_entity.dart';
import 'package:pos/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, OrganizationEntity>> findOrganization(String uniqueId);
  Future<Either<Failure, UserEntity>> login({
    required String uniqueId,
    required String email,
    required String password,
  });
  Future<Either<Failure, void>> logout(String uniqueId);
  Future<String?> getToken();
  Future<String?> getUniqueId();
  Future<void> clearSession();
}
