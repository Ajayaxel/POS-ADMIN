import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/data/models/branch_setup_request.dart';
import 'package:pos/features/onboarding/data/models/business_setup_request.dart';
import 'package:pos/features/onboarding/data/models/menu_item_request.dart';
import 'package:pos/features/onboarding/data/models/inventory_setup_request.dart';

import 'package:pos/features/onboarding/domain/entities/business_setup_entity.dart';
import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';
import 'package:pos/features/onboarding/domain/entities/paginated_menu_items_entity.dart';
import 'package:pos/features/onboarding/domain/entities/payment_gateway_entity.dart';

abstract class OnboardingRepository {
  Future<Either<Failure, BusinessSetupEntity>> getBusinessSetup(
    String uniqueId,
  );
  Future<Either<Failure, void>> saveBusinessSetup(
    String uniqueId,
    BusinessSetupRequest request,
  );
  Future<Either<Failure, void>> saveBranchSetup(
    String uniqueId,
    BranchSetupRequest request,
  );
  Future<Either<Failure, MenuSetupEntity>> getMenuSetup(String uniqueId);
  Future<Either<Failure, PaginatedMenuItemsEntity>> getMenuItems(
    String uniqueId, {
    int page = 1,
  });
  Future<Either<Failure, void>> saveMenuItem(
    String uniqueId,
    MenuItemRequest request,
  );
  Future<Either<Failure, void>> updateMenuItem(
    String uniqueId,
    int itemId,
    MenuItemRequest request,
  );
  Future<Either<Failure, void>> deleteMenuItem(String uniqueId, int itemId);
  Future<void> saveCompletedStep(int step);
  Future<int> getCompletedStep();
  Future<Either<Failure, List<PaymentGatewayEntity>>> getPaymentGateways(
    String uniqueId,
  );
  Future<Either<Failure, void>> saveInventorySetup(
    String uniqueId,
    InventorySetupRequest request,
  );
  Future<void> setOnboardingShown();
  Future<bool> isOnboardingShown();
}
