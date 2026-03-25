import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/discounts/data/datasource/discounts_remote_datasource.dart';
import 'package:pos/features/discounts/domain/entities/discount_entity.dart';
import 'package:pos/features/discounts/domain/entities/discount_form_data_entity.dart';
import 'package:pos/features/discounts/domain/repository/discounts_repository.dart';

class DiscountsRepositoryImpl implements DiscountsRepository {
  final DiscountsRemoteDataSource remoteDataSource;

  DiscountsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<DiscountEntity>>> getDiscounts(
    String uniqueId,
  ) async {
    try {
      final discounts = await remoteDataSource.getDiscounts(uniqueId);
      return Right(discounts);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDiscount(
    String uniqueId,
    int discountId,
  ) async {
    try {
      await remoteDataSource.deleteDiscount(uniqueId, discountId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateDiscount(
    String uniqueId,
    int discountId,
    Map<String, dynamic> body,
  ) async {
    try {
      await remoteDataSource.updateDiscount(uniqueId, discountId, body);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createDiscount(
    String uniqueId,
    Map<String, dynamic> body,
  ) async {
    try {
      await remoteDataSource.createDiscount(uniqueId, body);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DiscountFormDataEntity>> getDiscountFormData(
    String uniqueId,
  ) async {
    try {
      final formData = await remoteDataSource.getDiscountFormData(uniqueId);
      return Right(formData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
