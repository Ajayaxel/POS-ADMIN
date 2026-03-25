import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/data/datasource/onboarding_local_datasource.dart';
import 'package:pos/features/onboarding/data/datasource/onboarding_remote_datasource.dart';
import 'package:pos/features/onboarding/data/models/branch_setup_request.dart';
import 'package:pos/features/onboarding/data/models/business_setup_request.dart';
import 'package:pos/features/onboarding/data/models/inventory_setup_request.dart';
import 'package:pos/features/onboarding/data/models/menu_item_request.dart';
import 'package:pos/features/onboarding/domain/entities/business_setup_entity.dart';
import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';
import 'package:pos/features/onboarding/domain/entities/paginated_menu_items_entity.dart';
import 'package:pos/features/onboarding/domain/entities/payment_gateway_entity.dart';

import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingRemoteDataSource remoteDataSource;
  final OnboardingLocalDataSource localDataSource;

  OnboardingRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, BusinessSetupEntity>> getBusinessSetup(
    String uniqueId,
  ) async {
    try {
      final result = await remoteDataSource.getBusinessSetup(uniqueId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveBusinessSetup(
    String uniqueId,
    BusinessSetupRequest request,
  ) async {
    try {
      await remoteDataSource.saveBusinessSetup(uniqueId, request);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveBranchSetup(
    String uniqueId,
    BranchSetupRequest request,
  ) async {
    try {
      await remoteDataSource.saveBranchSetup(uniqueId, request);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MenuSetupEntity>> getMenuSetup(String uniqueId) async {
    try {
      final result = await remoteDataSource.getMenuSetup(uniqueId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PaginatedMenuItemsEntity>> getMenuItems(
    String uniqueId, {
    int page = 1,
  }) async {
    try {
      final result = await remoteDataSource.getMenuItems(uniqueId, page: page);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveMenuItem(
    String uniqueId,
    MenuItemRequest request,
  ) async {
    try {
      await remoteDataSource.saveMenuItem(uniqueId, request);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMenuItem(
    String uniqueId,
    int itemId,
    MenuItemRequest request,
  ) async {
    try {
      await remoteDataSource.updateMenuItem(uniqueId, itemId, request);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMenuItem(
    String uniqueId,
    int itemId,
  ) async {
    try {
      await remoteDataSource.deleteMenuItem(uniqueId, itemId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<void> saveCompletedStep(int step) async {
    await localDataSource.saveCompletedStep(step);
  }

  @override
  Future<int> getCompletedStep() async {
    return await localDataSource.getCompletedStep();
  }

  @override
  Future<Either<Failure, List<PaymentGatewayEntity>>> getPaymentGateways(
    String uniqueId,
  ) async {
    try {
      final result = await remoteDataSource.getPaymentGateways(uniqueId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveInventorySetup(
    String uniqueId,
    InventorySetupRequest request,
  ) async {
    try {
      await remoteDataSource.saveInventorySetup(uniqueId, request);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<void> setOnboardingShown() async {
    await localDataSource.setOnboardingShown();
  }

  @override
  Future<bool> isOnboardingShown() async {
    return localDataSource.isOnboardingShown();
  }
}
