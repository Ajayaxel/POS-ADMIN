import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pos/core/network/auth_interceptor.dart';
import 'package:pos/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:pos/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:pos/features/auth/data/repository_impl/auth_repository_impl.dart';
import 'package:pos/features/auth/domain/usecases/check_auth_status_usecase.dart';
import 'package:pos/features/auth/domain/usecases/find_organization_usecase.dart';
import 'package:pos/features/auth/domain/usecases/login_usecase.dart';
import 'package:pos/features/auth/domain/usecases/logout_usecase.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_event.dart';
import 'package:pos/features/subscription/data/datasource/subscription_remote_datasource.dart';
import 'package:pos/features/subscription/data/repository_impl/subscription_repository_impl.dart';
import 'package:pos/features/subscription/domain/repository/subscription_repository.dart';
import 'package:pos/features/subscription/domain/usecases/get_subscription_plans_usecase.dart';
import 'package:pos/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:pos/features/onboarding/data/datasource/onboarding_local_datasource.dart';
import 'package:pos/features/onboarding/data/datasource/onboarding_remote_datasource.dart';
import 'package:pos/features/onboarding/data/repository_impl/onboarding_repository_impl.dart';
import 'package:pos/features/onboarding/domain/usecases/get_business_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_business_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_branch_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_menu_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_menu_items_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_menu_item_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/update_menu_item_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/delete_menu_item_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_onboarding_step_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_onboarding_step_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_payment_gateways_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_inventory_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/is_onboarding_shown_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/set_onboarding_shown_usecase.dart';

import 'package:pos/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:pos/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:pos/features/sales/data/datasource/sales_remote_datasource.dart';
import 'package:pos/features/sales/data/repository_impl/sales_repository_impl.dart';
import 'package:pos/features/sales/domain/usecases/get_orders_usecase.dart';
import 'package:pos/features/sales/domain/usecases/get_branches_usecase.dart';
import 'package:pos/features/sales/presentation/bloc/sales_bloc.dart';
import 'package:pos/features/inventory/data/datasource/inventory_remote_datasource.dart';
import 'package:pos/features/inventory/data/repository_impl/inventory_repository_impl.dart';
import 'package:pos/features/inventory/domain/usecases/get_units_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_suppliers_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_ingredients_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_purchases_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_purchase_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_ingredient_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_supplier_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_unit_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_unit_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_supplier_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_ingredient_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_purchase_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_unit_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_supplier_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_ingredient_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_purchase_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_purchase_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_ingredient_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_supplier_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_unit_usecase.dart';
import 'package:pos/features/inventory/presentation/bloc/inventory_bloc.dart';
import 'package:pos/features/auth/presentation/screens/spalsh_screen.dart';
import 'package:pos/features/seating_plan/data/datasource/seating_plan_remote_datasource.dart';
import 'package:pos/features/seating_plan/data/repository_impl/seating_plan_repository_impl.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_tables_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_zones_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_floors_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_table_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_zone_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_floor_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/update_seating_plan_table_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_table_form_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_merges_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_merge_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/create_seating_plan_zone_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/update_seating_plan_zone_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_zone_form_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/create_seating_plan_floor_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/update_seating_plan_floor_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_floor_form_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/create_seating_plan_table_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_tables_by_branch_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_pos_general_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_pos_categories_with_items_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_pos_orders_by_branch_usecase.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_bloc.dart';
import 'package:pos/features/branches/data/datasource/branches_remote_datasource.dart';
import 'package:pos/features/branches/data/repository_impl/branches_repository_impl.dart';
import 'package:pos/features/branches/domain/usecases/get_admin_branches_usecase.dart';
import 'package:pos/features/branches/domain/usecases/delete_branch_usecase.dart';
import 'package:pos/features/branches/domain/usecases/get_branch_form_data_usecase.dart';
import 'package:pos/features/branches/domain/usecases/create_branch_usecase.dart';
import 'package:pos/features/branches/domain/usecases/update_branch_usecase.dart';
import 'package:pos/features/branches/presentation/bloc/branches_bloc.dart';
import 'package:pos/features/discounts/data/datasource/discounts_remote_datasource.dart';
import 'package:pos/features/discounts/data/repository_impl/discounts_repository_impl.dart';
import 'package:pos/features/discounts/domain/usecases/get_discounts_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/delete_discount_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/update_discount_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/create_discount_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/get_discount_form_data_usecase.dart';
import 'package:pos/features/discounts/presentation/bloc/discounts_bloc.dart';
import 'package:pos/features/menus/data/datasource/menus_remote_datasource.dart';
import 'package:pos/features/menus/data/repository_impl/menus_repository_impl.dart';
import 'package:pos/features/menus/presentation/bloc/menus_bloc.dart';
import 'package:pos/features/pos/data/datasource/pos_remote_datasource.dart';
import 'package:pos/features/pos/data/repository_impl/pos_repository_impl.dart';
import 'package:pos/features/pos/domain/usecases/get_registers_usecase.dart';
import 'package:pos/features/pos/domain/usecases/get_register_form_data_usecase.dart';
import 'package:pos/features/pos/domain/usecases/create_register_usecase.dart';
import 'package:pos/features/pos/domain/usecases/update_register_usecase.dart';
import 'package:pos/features/pos/domain/usecases/delete_register_usecase.dart';
import 'package:pos/features/pos/domain/usecases/get_sessions_usecase.dart';
import 'package:pos/features/pos/domain/usecases/create_session_usecase.dart';
import 'package:pos/features/pos/domain/usecases/close_session_usecase.dart';
import 'package:pos/features/pos/domain/usecases/get_cash_movements_usecase.dart';
import 'package:pos/features/pos/domain/usecases/get_session_details_usecase.dart';
import 'package:pos/features/pos/presentation/bloc/pos_bloc.dart';
import 'package:pos/themes/appcolors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();
  final dio = Dio(
    BaseOptions(
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  // Auth dependencies
  final authRemoteDataSource = AuthRemoteDataSourceImpl(dio: dio);
  final authLocalDataSource = AuthLocalDataSourceImpl(
    sharedPreferences: sharedPreferences,
  );

  // Add AuthInterceptor
  dio.interceptors.add(AuthInterceptor(localDataSource: authLocalDataSource));

  final authRepository = AuthRepositoryImpl(
    remoteDataSource: authRemoteDataSource,
    localDataSource: authLocalDataSource,
  );
  final findOrganizationUseCase = FindOrganizationUseCase(authRepository);
  final loginUseCase = LoginUseCase(authRepository);
  final logoutUseCase = LogoutUseCase(authRepository);
  final checkAuthStatusUseCase = CheckAuthStatusUseCase(authRepository);

  // Subscription dependencies
  final subRemoteDataSource = SubscriptionRemoteDataSourceImpl(dio: dio);
  final SubscriptionRepository subRepository = SubscriptionRepositoryImpl(
    remoteDataSource: subRemoteDataSource,
  );
  final getPlansUseCase = GetSubscriptionPlansUseCase(subRepository);

  // Onboarding dependencies
  final onboardingRemoteDataSource = OnboardingRemoteDataSourceImpl(dio: dio);
  final onboardingLocalDataSource = OnboardingLocalDataSourceImpl(
    sharedPreferences: sharedPreferences,
  );
  final onboardingRepository = OnboardingRepositoryImpl(
    remoteDataSource: onboardingRemoteDataSource,
    localDataSource: onboardingLocalDataSource,
  );
  final getBusinessSetupUseCase = GetBusinessSetupUseCase(onboardingRepository);
  final saveBusinessSetupUseCase = SaveBusinessSetupUseCase(
    onboardingRepository,
  );
  final saveBranchSetupUseCase = SaveBranchSetupUseCase(onboardingRepository);
  final getMenuSetupUseCase = GetMenuSetupUseCase(onboardingRepository);
  final getMenuItemsUseCase = GetMenuItemsUseCase(onboardingRepository);
  final saveMenuItemUseCase = SaveMenuItemUseCase(onboardingRepository);
  final updateMenuItemUseCase = UpdateMenuItemUseCase(onboardingRepository);
  final deleteMenuItemUseCase = DeleteMenuItemUseCase(onboardingRepository);
  final saveOnboardingStepUseCase = SaveOnboardingStepUseCase(
    onboardingRepository,
  );
  final getOnboardingStepUseCase = GetOnboardingStepUseCase(
    onboardingRepository,
  );
  final getPaymentGatewaysUseCase = GetPaymentGatewaysUseCase(
    onboardingRepository,
  );
  final saveInventorySetupUseCase = SaveInventorySetupUseCase(
    onboardingRepository,
  );
  final isOnboardingShownUseCase = IsOnboardingShownUseCase(
    onboardingRepository,
  );
  final setOnboardingShownUseCase = SetOnboardingShownUseCase(
    onboardingRepository,
  );

  // Sales dependencies
  final salesRemoteDataSource = SalesRemoteDataSourceImpl(dio: dio);
  final salesRepository = SalesRepositoryImpl(
    remoteDataSource: salesRemoteDataSource,
  );
  final getOrdersUseCase = GetOrdersUseCase(salesRepository);
  final getBranchesUseCase = GetBranchesUseCase(salesRepository);

  // Inventory dependencies
  final inventoryRemoteDataSource = InventoryRemoteDataSourceImpl(dio: dio);
  final inventoryRepository = InventoryRepositoryImpl(
    remoteDataSource: inventoryRemoteDataSource,
  );
  final getUnitsUseCase = GetUnitsUseCase(inventoryRepository);
  final getSuppliersUseCase = GetSuppliersUseCase(inventoryRepository);
  final getIngredientsUseCase = GetIngredientsUseCase(inventoryRepository);
  final getPurchasesUseCase = GetPurchasesUseCase(inventoryRepository);
  final deletePurchaseUseCase = DeletePurchaseUseCase(inventoryRepository);
  final deleteIngredientUseCase = DeleteIngredientUseCase(inventoryRepository);
  final deleteSupplierUseCase = DeleteSupplierUseCase(inventoryRepository);
  final deleteUnitUseCase = DeleteUnitUseCase(inventoryRepository);
  final addUnitUseCase = AddUnitUsecase(repository: inventoryRepository);
  final addSupplierUseCase = AddSupplierUsecase(
    repository: inventoryRepository,
  );
  final addIngredientUseCase = AddIngredientUsecase(
    repository: inventoryRepository,
  );
  final addPurchaseUseCase = AddPurchaseUsecase(
    repository: inventoryRepository,
  );
  final getUnitFormDataUseCase = GetUnitFormDataUseCase(
    repository: inventoryRepository,
  );
  final getSupplierFormDataUseCase = GetSupplierFormDataUseCase(
    repository: inventoryRepository,
  );
  final getIngredientFormDataUseCase = GetIngredientFormDataUseCase(
    repository: inventoryRepository,
  );
  final getPurchaseFormDataUseCase = GetPurchaseFormDataUseCase(
    repository: inventoryRepository,
  );
  final updatePurchaseUseCase = UpdatePurchaseUseCase(
    repository: inventoryRepository,
  );
  final updateIngredientUseCase = UpdateIngredientUseCase(
    repository: inventoryRepository,
  );
  final updateSupplierUseCase = UpdateSupplierUseCase(
    repository: inventoryRepository,
  );
  final updateUnitUseCase = UpdateUnitUseCase(repository: inventoryRepository);

  // Seating Plan dependencies
  final seatingPlanRemoteDataSource = SeatingPlanRemoteDataSourceImpl(dio: dio);
  final seatingPlanRepository = SeatingPlanRepositoryImpl(
    remoteDataSource: seatingPlanRemoteDataSource,
  );
  final getSeatingPlanTablesUseCase = GetSeatingPlanTablesUseCase(
    seatingPlanRepository,
  );
  final getSeatingPlanTablesByBranchUseCase =
      GetSeatingPlanTablesByBranchUseCase(seatingPlanRepository);
  final getSeatingPlanZonesUseCase = GetSeatingPlanZonesUseCase(
    repository: seatingPlanRepository,
  );
  final getSeatingPlanFloorsUseCase = GetSeatingPlanFloorsUseCase(
    repository: seatingPlanRepository,
  );
  final deleteSeatingPlanTableUseCase = DeleteSeatingPlanTableUseCase(
    repository: seatingPlanRepository,
  );
  final deleteSeatingPlanZoneUseCase = DeleteSeatingPlanZoneUseCase(
    repository: seatingPlanRepository,
  );
  final deleteSeatingPlanFloorUseCase = DeleteSeatingPlanFloorUseCase(
    repository: seatingPlanRepository,
  );
  final updateSeatingPlanTableUseCase = UpdateSeatingPlanTableUseCase(
    repository: seatingPlanRepository,
  );
  final getSeatingPlanTableFormDataUseCase = GetSeatingPlanTableFormDataUseCase(
    repository: seatingPlanRepository,
  );
  final getSeatingPlanMergesUseCase = GetSeatingPlanMergesUseCase(
    repository: seatingPlanRepository,
  );
  final deleteSeatingPlanMergeUseCase = DeleteSeatingPlanMergeUseCase(
    repository: seatingPlanRepository,
  );
  final createSeatingPlanZoneUseCase = CreateSeatingPlanZoneUseCase(
    repository: seatingPlanRepository,
  );
  final updateSeatingPlanZoneUseCase = UpdateSeatingPlanZoneUseCase(
    repository: seatingPlanRepository,
  );
  final getSeatingPlanZoneFormDataUseCase = GetSeatingPlanZoneFormDataUseCase(
    repository: seatingPlanRepository,
  );
  final createSeatingPlanFloorUseCase = CreateSeatingPlanFloorUseCase(
    repository: seatingPlanRepository,
  );
  final updateSeatingPlanFloorUseCase = UpdateSeatingPlanFloorUseCase(
    repository: seatingPlanRepository,
  );
  final getSeatingPlanFloorFormDataUseCase = GetSeatingPlanFloorFormDataUseCase(
    repository: seatingPlanRepository,
  );
  final createSeatingPlanTableUseCase = CreateSeatingPlanTableUseCase(
    repository: seatingPlanRepository,
  );
  final getPosGeneralDataUseCase = GetPosGeneralDataUseCase(
    repository: seatingPlanRepository,
  );
  final getPosCategoriesWithItemsUseCase = GetPosCategoriesWithItemsUseCase(
    repository: seatingPlanRepository,
  );
  final getPosOrdersByBranchUseCase = GetPosOrdersByBranchUseCase(
    repository: seatingPlanRepository,
  );

  // Branches dependencies
  final branchesRemoteDataSource = BranchesRemoteDataSourceImpl(dio: dio);
  final branchesRepository = BranchesRepositoryImpl(
    remoteDataSource: branchesRemoteDataSource,
  );
  final getAdminBranchesUseCase = GetAdminBranchesUseCase(branchesRepository);
  final deleteBranchUseCase = DeleteBranchUseCase(branchesRepository);
  final getBranchFormDataUseCase = GetBranchFormDataUseCase(branchesRepository);
  final createBranchUseCase = CreateBranchUseCase(branchesRepository);
  final updateBranchUseCase = UpdateBranchUseCase(branchesRepository);

  // Discounts dependencies
  final discountsRemoteDataSource = DiscountsRemoteDataSourceImpl(dio: dio);
  final discountsRepository = DiscountsRepositoryImpl(
    remoteDataSource: discountsRemoteDataSource,
  );
  final getDiscountsUseCase = GetDiscountsUseCase(discountsRepository);
  final deleteDiscountUseCase = DeleteDiscountUseCase(discountsRepository);
  final updateDiscountUseCase = UpdateDiscountUseCase(discountsRepository);
  final createDiscountUseCase = CreateDiscountUseCase(discountsRepository);
  final getDiscountFormDataUseCase = GetDiscountFormDataUseCase(
    discountsRepository,
  );

  // Menus dependencies
  final menusRemoteDataSource = MenusRemoteDataSourceImpl(dio: dio);
  final menusRepository = MenusRepositoryImpl(
    remoteDataSource: menusRemoteDataSource,
  );

  // Pos dependencies
  final posRemoteDataSource = PosRemoteDataSourceImpl(dio: dio);
  final posRepository = PosRepositoryImpl(
    remoteDataSource: posRemoteDataSource,
  );
  final getRegistersUseCase = GetRegistersUseCase(posRepository);
  final getRegisterFormDataUseCase = GetRegisterFormDataUseCase(posRepository);
  final createRegisterUseCase = CreateRegisterUseCase(posRepository);
  final updateRegisterUseCase = UpdateRegisterUseCase(posRepository);
  final deleteRegisterUseCase = DeleteRegisterUseCase(posRepository);
  final getSessionsUseCase = GetSessionsUseCase(posRepository);
  final createSessionUseCase = CreateSessionUseCase(posRepository);
  final closeSessionUseCase = CloseSessionUseCase(posRepository);
  final getCashMovementsUseCase = GetCashMovementsUseCase(posRepository);
  final getSessionDetailsUseCase = GetSessionDetailsUseCase(posRepository);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(
            findOrganizationUseCase: findOrganizationUseCase,
            loginUseCase: loginUseCase,
            logoutUseCase: logoutUseCase,
            checkAuthStatusUseCase: checkAuthStatusUseCase,
          )..add(AppStarted()),
        ),
        BlocProvider(
          create: (context) =>
              SubscriptionBloc(getSubscriptionPlansUseCase: getPlansUseCase),
        ),
        BlocProvider(
          create: (context) => OnboardingBloc(
            getBusinessSetupUseCase: getBusinessSetupUseCase,
            saveBusinessSetupUseCase: saveBusinessSetupUseCase,
            saveBranchSetupUseCase: saveBranchSetupUseCase,
            getMenuSetupUseCase: getMenuSetupUseCase,
            getMenuItemsUseCase: getMenuItemsUseCase,
            saveMenuItemUseCase: saveMenuItemUseCase,
            updateMenuItemUseCase: updateMenuItemUseCase,
            deleteMenuItemUseCase: deleteMenuItemUseCase,
            saveOnboardingStepUseCase: saveOnboardingStepUseCase,
            getOnboardingStepUseCase: getOnboardingStepUseCase,
            getPaymentGatewaysUseCase: getPaymentGatewaysUseCase,
            saveInventorySetupUseCase: saveInventorySetupUseCase,
            isOnboardingShownUseCase: isOnboardingShownUseCase,
            setOnboardingShownUseCase: setOnboardingShownUseCase,
          )..add(LoadOnboardingStep()),
        ),
        BlocProvider(
          create: (context) => SalesBloc(
            getOrdersUseCase: getOrdersUseCase,
            getBranchesUseCase: getBranchesUseCase,
          ),
        ),
        BlocProvider(
          create: (context) => InventoryBloc(
            getUnitsUseCase: getUnitsUseCase,
            getSuppliersUseCase: getSuppliersUseCase,
            getIngredientsUseCase: getIngredientsUseCase,
            getPurchasesUseCase: getPurchasesUseCase,
            deletePurchaseUseCase: deletePurchaseUseCase,
            deleteIngredientUseCase: deleteIngredientUseCase,
            deleteSupplierUseCase: deleteSupplierUseCase,
            deleteUnitUseCase: deleteUnitUseCase,
            addUnitUsecase: addUnitUseCase,
            addSupplierUsecase: addSupplierUseCase,
            addIngredientUsecase: addIngredientUseCase,
            addPurchaseUsecase: addPurchaseUseCase,
            getUnitFormDataUseCase: getUnitFormDataUseCase,
            getSupplierFormDataUseCase: getSupplierFormDataUseCase,
            getIngredientFormDataUseCase: getIngredientFormDataUseCase,
            getPurchaseFormDataUseCase: getPurchaseFormDataUseCase,
            updatePurchaseUseCase: updatePurchaseUseCase,
            updateIngredientUseCase: updateIngredientUseCase,
            updateSupplierUseCase: updateSupplierUseCase,
            updateUnitUseCase: updateUnitUseCase,
          ),
        ),
        BlocProvider(
          create: (context) => SeatingPlanBloc(
            getSeatingPlanTablesUseCase: getSeatingPlanTablesUseCase,
            getSeatingPlanTablesByBranchUseCase:
                getSeatingPlanTablesByBranchUseCase,
            getSeatingPlanZonesUseCase: getSeatingPlanZonesUseCase,
            getSeatingPlanFloorsUseCase: getSeatingPlanFloorsUseCase,
            deleteSeatingPlanTableUseCase: deleteSeatingPlanTableUseCase,
            deleteSeatingPlanZoneUseCase: deleteSeatingPlanZoneUseCase,
            deleteSeatingPlanFloorUseCase: deleteSeatingPlanFloorUseCase,
            updateSeatingPlanTableUseCase: updateSeatingPlanTableUseCase,
            getSeatingPlanTableFormDataUseCase:
                getSeatingPlanTableFormDataUseCase,
            getSeatingPlanMergesUseCase: getSeatingPlanMergesUseCase,
            deleteSeatingPlanMergeUseCase: deleteSeatingPlanMergeUseCase,
            createSeatingPlanZoneUseCase: createSeatingPlanZoneUseCase,
            updateSeatingPlanZoneUseCase: updateSeatingPlanZoneUseCase,
            getSeatingPlanZoneFormDataUseCase:
                getSeatingPlanZoneFormDataUseCase,
            createSeatingPlanFloorUseCase: createSeatingPlanFloorUseCase,
            updateSeatingPlanFloorUseCase: updateSeatingPlanFloorUseCase,
            getSeatingPlanFloorFormDataUseCase:
                getSeatingPlanFloorFormDataUseCase,
            createSeatingPlanTableUseCase: createSeatingPlanTableUseCase,
            getPosGeneralDataUseCase: getPosGeneralDataUseCase,
            getPosCategoriesWithItemsUseCase: getPosCategoriesWithItemsUseCase,
            getPosOrdersByBranchUseCase: getPosOrdersByBranchUseCase,
          ),
        ),
        BlocProvider(
          create: (context) => BranchesBloc(
            getBranchesUseCase: getAdminBranchesUseCase,
            deleteBranchUseCase: deleteBranchUseCase,
            getBranchFormDataUseCase: getBranchFormDataUseCase,
            createBranchUseCase: createBranchUseCase,
            updateBranchUseCase: updateBranchUseCase,
          ),
        ),
        BlocProvider(
          create: (context) => DiscountsBloc(
            getDiscountsUseCase: getDiscountsUseCase,
            deleteDiscountUseCase: deleteDiscountUseCase,
            updateDiscountUseCase: updateDiscountUseCase,
            createDiscountUseCase: createDiscountUseCase,
            getDiscountFormDataUseCase: getDiscountFormDataUseCase,
          ),
        ),
        BlocProvider(
          create: (context) => MenusBloc(repository: menusRepository),
        ),
        BlocProvider(
          create: (context) => PosBloc(
            getRegistersUseCase: getRegistersUseCase,
            getRegisterFormDataUseCase: getRegisterFormDataUseCase,
            createRegisterUseCase: createRegisterUseCase,
            updateRegisterUseCase: updateRegisterUseCase,
            deleteRegisterUseCase: deleteRegisterUseCase,
            getSessionsUseCase: getSessionsUseCase,
            createSessionUseCase: createSessionUseCase,
            closeSessionUseCase: closeSessionUseCase,
            getCashMovementsUseCase: getCashMovementsUseCase,
            getSessionDetailsUseCase: getSessionDetailsUseCase,
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'POS Admin',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.redColor),
        useMaterial3: true,
        textTheme: GoogleFonts.latoTextTheme(Theme.of(context).textTheme),
      ),
      home: const SpalshScreen(),
    );
  }
}
