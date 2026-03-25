import 'package:equatable/equatable.dart';
import 'package:pos/features/onboarding/data/models/branch_setup_request.dart';
import 'package:pos/features/onboarding/data/models/business_setup_request.dart';
import 'package:pos/features/onboarding/data/models/inventory_setup_request.dart';
import 'package:pos/features/onboarding/data/models/menu_item_request.dart';

abstract class OnboardingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetBusinessSetupRequested extends OnboardingEvent {
  final String uniqueId;

  GetBusinessSetupRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class SaveBusinessSetupRequested extends OnboardingEvent {
  final String uniqueId;
  final BusinessSetupRequest request;

  SaveBusinessSetupRequested(this.uniqueId, this.request);

  @override
  List<Object?> get props => [uniqueId, request];
}

class SaveBranchSetupRequested extends OnboardingEvent {
  final String uniqueId;
  final BranchSetupRequest request;

  SaveBranchSetupRequested(this.uniqueId, this.request);

  @override
  List<Object?> get props => [uniqueId, request];
}

class GetMenuSetupRequested extends OnboardingEvent {
  final String uniqueId;

  GetMenuSetupRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class GetMenuItemsRequested extends OnboardingEvent {
  final String uniqueId;
  final int page;
  final bool isLoadMore;

  GetMenuItemsRequested(
    this.uniqueId, {
    this.page = 1,
    this.isLoadMore = false,
  });

  @override
  List<Object?> get props => [uniqueId, page, isLoadMore];
}

class SaveMenuItemRequested extends OnboardingEvent {
  final String uniqueId;
  final MenuItemRequest request;

  SaveMenuItemRequested(this.uniqueId, this.request);

  @override
  List<Object?> get props => [uniqueId, request];
}

class UpdateMenuItemRequested extends OnboardingEvent {
  final String uniqueId;
  final int itemId;
  final MenuItemRequest request;

  UpdateMenuItemRequested(this.uniqueId, this.itemId, this.request);

  @override
  List<Object?> get props => [uniqueId, itemId, request];
}

class DeleteMenuItemRequested extends OnboardingEvent {
  final String uniqueId;
  final int itemId;

  DeleteMenuItemRequested(this.uniqueId, this.itemId);

  @override
  List<Object?> get props => [uniqueId, itemId];
}

class LoadOnboardingStep extends OnboardingEvent {}

class GetPaymentGatewaysRequested extends OnboardingEvent {
  final String uniqueId;

  GetPaymentGatewaysRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class SaveInventorySetupRequested extends OnboardingEvent {
  final String uniqueId;
  final InventorySetupRequest request;

  SaveInventorySetupRequested(this.uniqueId, this.request);

  @override
  List<Object?> get props => [uniqueId, request];
}

class MarkOnboardingAsShown extends OnboardingEvent {
  @override
  List<Object?> get props => [];
}
