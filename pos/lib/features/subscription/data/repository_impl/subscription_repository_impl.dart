import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/subscription/data/datasource/subscription_remote_datasource.dart';
import 'package:pos/features/subscription/domain/entities/subscription_plan_entity.dart';
import 'package:pos/features/subscription/domain/repository/subscription_repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource remoteDataSource;

  SubscriptionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SubscriptionPlanEntity>>> getSubscriptionPlans(
    String uniqueId,
  ) async {
    try {
      final result = await remoteDataSource.getSubscriptionPlans(uniqueId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
