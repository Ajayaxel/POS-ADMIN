import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:pos/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:pos/features/auth/domain/entities/organization_entity.dart';
import 'package:pos/features/auth/domain/entities/user_entity.dart';
import 'package:pos/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, OrganizationEntity>> findOrganization(
    String uniqueId,
  ) async {
    try {
      final result = await remoteDataSource.findOrganization(uniqueId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> login({
    required String uniqueId,
    required String email,
    required String password,
  }) async {
    try {
      final user = await remoteDataSource.login(
        uniqueId: uniqueId,
        email: email,
        password: password,
      );

      // Save token and uniqueId to local storage
      await localDataSource.saveToken(user.token);
      await localDataSource.saveUniqueId(uniqueId);

      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout(String uniqueId) async {
    try {
      await remoteDataSource.logout(uniqueId);
      await localDataSource.clearAll();
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<String?> getToken() {
    return localDataSource.getToken();
  }

  @override
  Future<String?> getUniqueId() {
    return localDataSource.getUniqueId();
  }

  @override
  Future<void> clearSession() {
    return localDataSource.clearAll();
  }
}
