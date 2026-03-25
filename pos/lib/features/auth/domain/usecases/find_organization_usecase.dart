import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/auth/domain/entities/organization_entity.dart';
import 'package:pos/features/auth/domain/repository/auth_repository.dart';

class FindOrganizationUseCase {
  final AuthRepository repository;

  FindOrganizationUseCase(this.repository);

  Future<Either<Failure, OrganizationEntity>> execute(String uniqueId) {
    return repository.findOrganization(uniqueId);
  }
}
