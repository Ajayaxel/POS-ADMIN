import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/onboarding/domain/entities/business_setup_entity.dart';
import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';
import 'package:pos/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:pos/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:pos/features/onboarding/presentation/bloc/onboarding_state.dart';
import 'package:pos/features/onboarding/domain/entities/payment_gateway_entity.dart';
import 'package:pos/features/onboarding/data/models/business_setup_request.dart';
import 'package:pos/features/onboarding/data/models/branch_setup_request.dart';
import 'package:pos/features/onboarding/data/models/menu_item_request.dart';
import 'package:pos/features/onboarding/data/models/inventory_setup_request.dart';

import 'package:pos/themes/appcolors.dart';
import 'package:pos/screens/dashboard/dashboard_screen.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/core/utils/widgets/app_toast.dart';
import 'package:pos/core/utils/widgets/delete_dialog.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final int totalSteps = 8;
  int _currentStep = 1;
  final _formKey = GlobalKey<FormState>();

  // Step 1 variables
  final _businessNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _pinCodeController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  String? _selectedBusinessTypeId;
  int? _selectedCountryId;
  bool _showBusinessNameError = false;
  bool _showPhoneError = false;
  bool _showPinCodeError = false;
  bool _showEmailError = false;
  bool _showAddressError = false;

  // Step 2 variables
  final _branchNameController = TextEditingController();
  final _branchAddressController = TextEditingController();
  final _branchPhoneController = TextEditingController();
  bool _showBranchNameError = false;
  bool _showBranchAddressError = false;
  bool _showBranchPhoneError = false;
  TimeOfDay? _openingTime;
  TimeOfDay? _closingTime;

  // Step 3 variables
  final _itemNameController = TextEditingController();
  final _variantController = TextEditingController();
  final _priceController = TextEditingController();
  final _taxController = TextEditingController();
  int? _selectedCategoryId;
  List<MenuItemEntity> _menuItems = [];
  List<CategoryEntity> _categories = [];
  int? _editingItemId;
  int _currentPage = 1;
  bool _hasMoreMenuItems = false;

  bool _inventoryEnabled = true;
  bool _tableManagementEnabled = true;
  bool _onlineOrdersEnabled = true;
  bool _kdsEnabled = true;
  String _selectedTheme = 'Light';
  List<PaymentGatewayEntity> _paymentGateways = [];
  final List<String> _selectedGateways = [];

  @override
  void initState() {
    super.initState();
    _fetchBusinessSetup();
  }

  void _fetchBusinessSetup() {
    final authState = context.read<AuthBloc>().state;
    String? uniqueId;
    if (authState is LoginSuccess) {
      uniqueId = authState.uniqueId;
    } else if (authState is Authenticated) {
      uniqueId = authState.uniqueId;
    } else if (authState is FindOrganizationSuccess) {
      uniqueId = authState.organization.uniqueId;
    }

    if (uniqueId != null) {
      context.read<OnboardingBloc>().add(GetBusinessSetupRequested(uniqueId));
    }
  }

  void _fetchMenuSetup() {
    final authState = context.read<AuthBloc>().state;
    String? uniqueId;
    if (authState is LoginSuccess) {
      uniqueId = authState.uniqueId;
    } else if (authState is Authenticated) {
      uniqueId = authState.uniqueId;
    } else if (authState is FindOrganizationSuccess) {
      uniqueId = authState.organization.uniqueId;
    }

    if (uniqueId != null) {
      context.read<OnboardingBloc>().add(GetMenuSetupRequested(uniqueId));
      context.read<OnboardingBloc>().add(GetMenuItemsRequested(uniqueId));
    }
  }

  void _fetchPaymentGateways() {
    final authState = context.read<AuthBloc>().state;
    String? uniqueId;
    if (authState is LoginSuccess) {
      uniqueId = authState.uniqueId;
    } else if (authState is Authenticated) {
      uniqueId = authState.uniqueId;
    } else if (authState is FindOrganizationSuccess) {
      uniqueId = authState.organization.uniqueId;
    }

    if (uniqueId != null) {
      context.read<OnboardingBloc>().add(GetPaymentGatewaysRequested(uniqueId));
    }
  }

  @override
  void dispose() {
    _businessNameController.dispose();
    _phoneController.dispose();
    _pinCodeController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _branchNameController.dispose();
    _branchAddressController.dispose();
    _branchPhoneController.dispose();
    _itemNameController.dispose();
    _variantController.dispose();
    _priceController.dispose();
    _taxController.dispose();
    super.dispose();
  }

  void _validateAndNext() {
    if (_currentStep == 1) {
      setState(() {
        _showBusinessNameError = _businessNameController.text.trim().isEmpty;
        _showPhoneError = _phoneController.text.trim().isEmpty;
        _showPinCodeError = _pinCodeController.text.trim().isEmpty;
        _showEmailError = _emailController.text.trim().isEmpty;
        _showAddressError = _addressController.text.trim().isEmpty;
      });

      if (_showBusinessNameError ||
          _showPhoneError ||
          _showPinCodeError ||
          _showEmailError ||
          _showAddressError)
        return;

      if (_selectedBusinessTypeId == null) {
        AppToast.showError(context, "Please select a business type");
        return;
      }
      if (_selectedCountryId == null) {
        AppToast.showError(context, "Please select a country");
        return;
      }

      final authState = context.read<AuthBloc>().state;
      String? uniqueId;
      if (authState is LoginSuccess) {
        uniqueId = authState.uniqueId;
      } else if (authState is Authenticated) {
        uniqueId = authState.uniqueId;
      } else if (authState is FindOrganizationSuccess) {
        uniqueId = authState.organization.uniqueId;
      }

      if (uniqueId != null) {
        final request = BusinessSetupRequest(
          businessName: _businessNameController.text.trim(),
          businessType: _selectedBusinessTypeId!,
          countryId: _selectedCountryId!,
          phone: _phoneController.text.trim(),
          pinCode: _pinCodeController.text.trim(),
          email: _emailController.text.trim(),
          address: _addressController.text.trim(),
        );
        context.read<OnboardingBloc>().add(
          SaveBusinessSetupRequested(uniqueId, request),
        );
      }
    } else if (_currentStep == 2) {
      setState(() {
        _showBranchNameError = _branchNameController.text.trim().isEmpty;
        _showBranchAddressError = _branchAddressController.text.trim().isEmpty;
        _showBranchPhoneError = _branchPhoneController.text.trim().isEmpty;
      });

      if (_showBranchNameError ||
          _showBranchAddressError ||
          _showBranchPhoneError)
        return;

      if (_openingTime == null || _closingTime == null) {
        AppToast.showError(context, "Please select opening and closing times");
        return;
      }

      final authState = context.read<AuthBloc>().state;
      String? uniqueId;
      if (authState is LoginSuccess) {
        uniqueId = authState.uniqueId;
      } else if (authState is Authenticated) {
        uniqueId = authState.uniqueId;
      } else if (authState is FindOrganizationSuccess) {
        uniqueId = authState.organization.uniqueId;
      }

      if (uniqueId != null) {
        final request = BranchSetupRequest(
          branchName: _branchNameController.text.trim(),
          branchAddress: _branchAddressController.text.trim(),
          branchPhone: _branchPhoneController.text.trim(),
          openingTime:
              '${_openingTime!.hour.toString().padLeft(2, '0')}:${_openingTime!.minute.toString().padLeft(2, '0')}',
          closingTime:
              '${_closingTime!.hour.toString().padLeft(2, '0')}:${_closingTime!.minute.toString().padLeft(2, '0')}',
        );
        context.read<OnboardingBloc>().add(
          SaveBranchSetupRequested(uniqueId, request),
        );
      }
    } else if (_currentStep == 3) {
      _goToNextStep();
    } else if (_currentStep == 5) {
      final authState = context.read<AuthBloc>().state;
      String? uniqueId;
      if (authState is LoginSuccess) {
        uniqueId = authState.uniqueId;
      } else if (authState is Authenticated) {
        uniqueId = authState.uniqueId;
      } else if (authState is FindOrganizationSuccess) {
        uniqueId = authState.organization.uniqueId;
      }

      if (uniqueId != null) {
        final request = InventorySetupRequest(
          branchId:
              1, // Defaulting to 1 as per user requirement, but ideally should be dynamic
          lowStockAlerts: _inventoryEnabled,
        );
        context.read<OnboardingBloc>().add(
          SaveInventorySetupRequested(uniqueId, request),
        );
      }
    } else {
      _goToNextStep();
    }
  }

  void _addMenuItem() {
    if (_itemNameController.text.trim().isEmpty) {
      AppToast.showError(context, "Item name is required");
      return;
    }
    if (_priceController.text.trim().isEmpty) {
      AppToast.showError(context, "Price is required");
      return;
    }
    if (_selectedCategoryId == null) {
      AppToast.showError(context, "Category is required");
      return;
    }

    final authState = context.read<AuthBloc>().state;
    String? uniqueId;
    if (authState is LoginSuccess) {
      uniqueId = authState.uniqueId;
    } else if (authState is Authenticated) {
      uniqueId = authState.uniqueId;
    } else if (authState is FindOrganizationSuccess) {
      uniqueId = authState.organization.uniqueId;
    }

    if (uniqueId != null) {
      final request = MenuItemRequest(
        name: _itemNameController.text.trim(),
        variant: _variantController.text.trim(),
        tax: double.tryParse(_taxController.text.trim()) ?? 0.0,
        price: double.tryParse(_priceController.text.trim()) ?? 0.0,
        categoryId: _selectedCategoryId!,
      );

      if (_editingItemId != null) {
        context.read<OnboardingBloc>().add(
          UpdateMenuItemRequested(uniqueId, _editingItemId!, request),
        );
      } else {
        context.read<OnboardingBloc>().add(
          SaveMenuItemRequested(uniqueId, request),
        );
      }
    }
  }

  void _deleteItem(int itemId) {
    final authState = context.read<AuthBloc>().state;
    String? uniqueId;
    if (authState is LoginSuccess) {
      uniqueId = authState.uniqueId;
    } else if (authState is Authenticated) {
      uniqueId = authState.uniqueId;
    } else if (authState is FindOrganizationSuccess) {
      uniqueId = authState.organization.uniqueId;
    }

    if (uniqueId != null) {
      context.read<OnboardingBloc>().add(
        DeleteMenuItemRequested(uniqueId, itemId),
      );
    }
  }

  void _goToNextStep() {
    if (_currentStep < totalSteps) {
      setState(() {
        _currentStep++;
      });
      if (_currentStep == 3) {
        _fetchMenuSetup();
      }
      if (_currentStep == 4) {
        _fetchPaymentGateways();
      }
    } else {
      // Onboarding complete, navigate to dashboard
      context.read<OnboardingBloc>().add(MarkOnboardingAsShown());
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocConsumer<OnboardingBloc, OnboardingState>(
          listener: (context, state) {
            if (state is OnboardingError) {
              AppToast.showError(context, state.message);
            } else if (state is BusinessSetupSaved) {
              AppToast.showSuccess(
                context,
                "Business setup saved successfully",
              );
              _goToNextStep();
            } else if (state is BranchSetupSaved) {
              AppToast.showSuccess(context, "Branch setup saved successfully");
              _goToNextStep();
            } else if (state is MenuItemSaved) {
              AppToast.showSuccess(context, "Item added successfully");
              _itemNameController.clear();
              _variantController.clear();
              _priceController.clear();

              final authState = context.read<AuthBloc>().state;
              String? uniqueId;
              if (authState is LoginSuccess) {
                uniqueId = authState.uniqueId;
              } else if (authState is Authenticated) {
                uniqueId = authState.uniqueId;
              } else if (authState is FindOrganizationSuccess) {
                uniqueId = authState.organization.uniqueId;
              }
              if (uniqueId != null) {
                context.read<OnboardingBloc>().add(
                  GetMenuItemsRequested(uniqueId),
                );
              }
            } else if (state is InventorySetupSaved) {
              print("Inventory Setup Saved State received in UI");
              AppToast.showSuccess(
                context,
                "Inventory setup saved successfully",
              );
              _goToNextStep();
            } else if (state is MenuItemUpdated) {
              AppToast.showSuccess(context, "Item updated successfully");

              if (_editingItemId != null) {
                // Update the item locally
                final itemIndex = _menuItems.indexWhere(
                  (item) => item.id == _editingItemId,
                );
                if (itemIndex != -1) {
                  final oldItem = _menuItems[itemIndex];
                  final updatedItem = MenuItemEntity(
                    id: oldItem.id,
                    name: _itemNameController.text.trim(),
                    variant: _variantController.text.isEmpty
                        ? null
                        : _variantController.text.trim(),
                    tax: _taxController.text.isEmpty
                        ? null
                        : _taxController.text.trim(),
                    price: _priceController.text.trim(),
                    isActive: oldItem.isActive,
                  );
                  setState(() {
                    _menuItems[itemIndex] = updatedItem;
                    _editingItemId = null;
                  });
                }
              }

              // Clear the form
              setState(() {
                _itemNameController.clear();
                _variantController.clear();
                _priceController.clear();
                _selectedCategoryId = null; // reset category drop down
              });
            } else if (state is MenuItemDeleting) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const Center(child: AppLoader()),
              );
            } else if (state is MenuItemDeleted) {
              Navigator.pop(context); // Close loading dialog
              AppToast.showSuccess(context, "Item deleted successfully");

              // Remove the item locally to avoid a full UI rebuild and fetching state
              setState(() {
                _menuItems.removeWhere((item) => item.id == state.itemId);
              });
            } else if (state is OnboardingError) {
              // If we were deleting, close loader
              // This is tricky because we don't know if the error happened during delete
            } else if (state is OnboardingStepLoaded) {
              if (state.step > 1) {
                setState(() {
                  _currentStep = state.step;
                });
                if (_currentStep == 3) {
                  _fetchMenuSetup();
                }
                if (_currentStep == 4) {
                  _fetchPaymentGateways();
                }
              }
            } else if (state is OnboardingAlreadyShown) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardScreen(),
                ),
                (route) => false,
              );
            } else if (state is MenuSetupLoaded) {
              setState(() {
                _taxController.text = state.menuData.defaultTaxRate;
                _categories = state.menuData.categories;
              });
            } else if (state is MenuItemsLoaded) {
              setState(() {
                _menuItems = List<MenuItemEntity>.from(state.items);
                _currentPage = state.currentPage;
                _hasMoreMenuItems = state.hasMore;
              });
            } else if (state is MenuItemsLoadingMore) {
              setState(() {
                _menuItems = List<MenuItemEntity>.from(state.existingItems);
              });
            } else if (state is PaymentGatewaysLoaded) {
              setState(() {
                _paymentGateways = state.gateways;
              });
            }
          },
          builder: (context, state) {
            if ((state is BusinessSetupLoading && _currentStep == 1) ||
                (state is MenuSetupLoading && _currentStep == 3) ||
                (state is PaymentGatewaysLoading && _currentStep == 4)) {
              return const Center(child: AppLoader());
            }

            return Stack(
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 20.0 : 40.0,
                            vertical: 24.0,
                          ),
                          child: Column(
                            mainAxisAlignment: _currentStep == 8
                                ? MainAxisAlignment.center
                                : MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_currentStep < 8) ...[
                                Text(
                                  'POS Super Admin',
                                  style: GoogleFonts.lato(
                                    color: AppColors.redColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Center(
                                  child: Container(
                                    constraints: const BoxConstraints(
                                      maxWidth: 600,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: List.generate(
                                        totalSteps * 2 - 1,
                                        (index) {
                                          if (index.isEven) {
                                            int stepNum = (index ~/ 2) + 1;
                                            bool isActive =
                                                stepNum == _currentStep;
                                            bool isCompleted =
                                                stepNum < _currentStep;

                                            return Container(
                                              width: isMobile ? 30 : 36,
                                              height: isMobile ? 30 : 36,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: isActive
                                                    ? AppColors.redColor
                                                    : (isCompleted
                                                          ? AppColors.redColor
                                                          : const Color(
                                                              0xFF9E9E9E,
                                                            )),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  stepNum.toString(),
                                                  style: GoogleFonts.lato(
                                                    color: Colors.white,
                                                    fontSize: isMobile
                                                        ? 12
                                                        : 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else {
                                            return Expanded(
                                              child: Container(
                                                height: 1,
                                                color: const Color(0xFFE0E0E0),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 50),
                              ],
                              Center(
                                child: Container(
                                  constraints: const BoxConstraints(
                                    maxWidth: 600,
                                  ),
                                  child: Form(
                                    key: _formKey,
                                    child: _buildStepContent(isMobile, state),
                                  ),
                                ),
                              ),
                              if (_currentStep < 8) const SizedBox(height: 100),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                if (_currentStep == 5 && !isMobile)
                  Positioned(left: 40, bottom: 40, child: _buildInventoryTip()),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildStepContent(bool isMobile, OnboardingState state) {
    switch (_currentStep) {
      case 1:
        return _buildStep1(isMobile, state);
      case 2:
        return _buildStep2(isMobile, state);
      case 3:
        return _buildStep3(isMobile, state);
      case 4:
        return _buildStep4(isMobile);
      case 5:
        return _buildStep5(isMobile, state);
      case 6:
        return _buildStep6(isMobile);
      case 7:
        return _buildStep7(isMobile);
      case 8:
        return _buildStep8(isMobile);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1(bool isMobile, OnboardingState state) {
    List<BusinessTypeEntity> businessTypes = [];
    List<CountryEntity> countries = [];

    if (state is BusinessSetupLoaded) {
      businessTypes = state.setupData.businessTypes;
      countries = state.setupData.countries;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(
          'Business Setup',
          'Provide basic information to personalize your POS',
          isMobile,
        ),
        const SizedBox(height: 40),
        _buildTextField(
          controller: _businessNameController,
          label: 'Business Name *',
          showError: _showBusinessNameError,
          errorText: 'Business name is required',
          onChanged: (val) {
            if (_showBusinessNameError && val.isNotEmpty) {
              setState(() => _showBusinessNameError = false);
            }
          },
        ),
        const SizedBox(height: 20),
        isMobile
            ? Column(
                children: [
                  _buildBusinessTypeDropdown(businessTypes),
                  const SizedBox(height: 20),
                  _buildCountryDropdown(countries),
                ],
              )
            : Row(
                children: [
                  Expanded(child: _buildBusinessTypeDropdown(businessTypes)),
                  const SizedBox(width: 20),
                  Expanded(child: _buildCountryDropdown(countries)),
                ],
              ),
        const SizedBox(height: 20),
        isMobile
            ? Column(
                children: [
                  _buildTextField(
                    controller: _phoneController,
                    label: 'Phone Number *',
                    showError: _showPhoneError,
                    errorText: 'Phone number is required',
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    controller: _pinCodeController,
                    label: 'Pin code*',
                    showError: _showPinCodeError,
                    errorText: 'Pin code is required',
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildTextField(
                      controller: _phoneController,
                      label: 'Phone Number *',
                      showError: _showPhoneError,
                      errorText: 'Phone number is required',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 1,
                    child: _buildTextField(
                      controller: _pinCodeController,
                      label: 'Pin code*',
                      showError: _showPinCodeError,
                      errorText: 'Pin code is required',
                    ),
                  ),
                ],
              ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _emailController,
          label: 'Email ID *',
          showError: _showEmailError,
          errorText: 'Email ID is required',
        ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _addressController,
          label: 'Address *',
          showError: _showAddressError,
          errorText: 'Address is required',
        ),
        const SizedBox(height: 40),
        state is BusinessSetupSaving
            ? const Center(child: AppLoader())
            : _buildNextButton(),
      ],
    );
  }

  Widget _buildBusinessTypeDropdown(List<BusinessTypeEntity> types) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: _selectedBusinessTypeId,
          hint: Text(
            'Business Type *',
            style: GoogleFonts.lato(color: Colors.grey[500], fontSize: 14),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          items: types.map((type) {
            return DropdownMenuItem<String>(
              value: type.id,
              child: Text(type.name, style: GoogleFonts.lato(fontSize: 14)),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedBusinessTypeId = value);
          },
        ),
      ),
    );
  }

  Widget _buildCountryDropdown(List<CountryEntity> countries) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          isExpanded: true,
          value: _selectedCountryId,
          hint: Text(
            'Country *',
            style: GoogleFonts.lato(color: Colors.grey[500], fontSize: 14),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          items: countries.map((country) {
            return DropdownMenuItem<int>(
              value: country.id,
              child: Text(country.name, style: GoogleFonts.lato(fontSize: 14)),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCountryId = value;
            });
          },
        ),
      ),
    );
  }

  Widget _buildStep2(bool isMobile, OnboardingState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(
          'Branch Setup',
          'Add your first branch. You can add more anytime.',
          isMobile,
        ),
        const SizedBox(height: 40),
        _buildTextField(
          controller: _branchNameController,
          label: 'Branch Name *',
          showError: _showBranchNameError,
          errorText: 'Branch name is required',
          onChanged: (val) {
            if (_showBranchNameError && val.isNotEmpty) {
              setState(() => _showBranchNameError = false);
            }
          },
        ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _branchAddressController,
          label: 'Branch Address *',
          showError: _showBranchAddressError,
          errorText: 'Branch address is required',
          onChanged: (val) {
            if (_showBranchAddressError && val.isNotEmpty) {
              setState(() => _showBranchAddressError = false);
            }
          },
        ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _branchPhoneController,
          label: 'Branch Phone *',
          showError: _showBranchPhoneError,
          errorText: 'Branch phone is required',
          onChanged: (val) {
            if (_showBranchPhoneError && val.isNotEmpty) {
              setState(() => _showBranchPhoneError = false);
            }
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _buildTimePickerField(
                label: 'Opening Time',
                time: _openingTime,
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (time != null) setState(() => _openingTime = time);
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildTimePickerField(
                label: 'Closing Time',
                time: _closingTime,
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (time != null) setState(() => _closingTime = time);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
        state is BranchSetupSaving
            ? const Center(child: AppLoader())
            : _buildNextButton(),
      ],
    );
  }

  Widget _buildStep3(bool isMobile, OnboardingState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildHeading(
                'Menu Configuration',
                'Build your menu with items, pricing, and customizations.',
                isMobile,
              ),
            ),
            state is MenuItemSaving || state is MenuItemUpdating
                ? const AppLoader()
                : _buildAddButton(
                    onTap: _addMenuItem,
                    icon: _editingItemId != null ? Icons.check : Icons.add,
                  ),
          ],
        ),
        const SizedBox(height: 15),
        state is MenuSetupLoading
            ? const Center(child: AppLoader())
            : Row(
                children: [
                  Expanded(child: _buildCategoryDropdown(_categories)),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildTextField(
                      controller: _variantController,
                      label: 'Variant',
                    ),
                  ),
                ],
              ),
        const SizedBox(height: 15),
        _buildTextField(controller: _itemNameController, label: 'Item Name'),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: _priceController,
                label: 'Price',
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _buildTextField(controller: _taxController, label: 'Tax'),
            ),
          ],
        ),
        const SizedBox(height: 15),
        state is MenuItemsLoading
            ? const Center(child: AppLoader())
            : Column(
                children: [
                  ..._menuItems.map((item) {
                    return _buildListItem(
                      title: item.name,
                      subtitle: item.variant ?? 'Standard',
                      price: '₹${item.price}',
                      tax: '${item.tax ?? '0'}%',
                      onEdit: () {
                        setState(() {
                          _editingItemId = item.id;
                          _itemNameController.text = item.name;
                          _variantController.text = item.variant ?? '';
                          _priceController.text = item.price.toString();
                          _taxController.text = item.tax?.toString() ?? '0';
                          _selectedCategoryId = null; // Re-select category
                        });
                      },
                      onDelete: () => DeleteDialog.show(
                        context,
                        title: 'Delete Item',
                        content:
                            'Are you sure you want to delete "${item.name}"? This action cannot be undone.',
                        onConfirm: () => _deleteItem(item.id),
                      ),
                    );
                  }).toList(),
                  if (state is MenuItemsLoadingMore)
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(child: AppLoader()),
                    )
                  else if (_hasMoreMenuItems)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Center(
                        child: TextButton(
                          onPressed: () {
                            final authState = context.read<AuthBloc>().state;
                            String? uniqueId;
                            if (authState is LoginSuccess) {
                              uniqueId = authState.uniqueId;
                            } else if (authState is Authenticated) {
                              uniqueId = authState.uniqueId;
                            } else if (authState is FindOrganizationSuccess) {
                              uniqueId = authState.organization.uniqueId;
                            }
                            if (uniqueId != null) {
                              context.read<OnboardingBloc>().add(
                                GetMenuItemsRequested(
                                  uniqueId,
                                  page: _currentPage + 1,
                                  isLoadMore: true,
                                ),
                              );
                            }
                          },
                          child: Text(
                            'Load More',
                            style: GoogleFonts.lato(
                              color: AppColors.redColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
        const SizedBox(height: 15),
        _buildNextButton(),
      ],
    );
  }

  Widget _buildCategoryDropdown(List<CategoryEntity> categories) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          isExpanded: true,
          value: _selectedCategoryId,
          hint: Text(
            'Category',
            style: GoogleFonts.lato(color: Colors.grey[500], fontSize: 14),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          items: categories.map((cat) {
            return DropdownMenuItem<int>(
              value: cat.id,
              child: Text(cat.name, style: GoogleFonts.lato(fontSize: 14)),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedCategoryId = value);
          },
        ),
      ),
    );
  }

  Widget _buildStep4(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(
          'Payment Setup',
          'Select how customers can pay',
          isMobile,
        ),
        const SizedBox(height: 40),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isMobile ? 2 : 3,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 1.1,
          ),
          itemCount: _paymentGateways.length,
          itemBuilder: (context, index) {
            final gateway = _paymentGateways[index];
            final isSelected = _selectedGateways.contains(gateway.value);

            return _buildPaymentCard(
              _getPaymentIcon(gateway.value),
              gateway.name,
              _getPaymentColor(gateway.value),
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedGateways.remove(gateway.value);
                  } else {
                    _selectedGateways.add(gateway.value);
                  }
                });
              },
            );
          },
        ),
        const SizedBox(height: 40),
        _buildNextButton(),
      ],
    );
  }

  Widget _buildStep5(bool isMobile, OnboardingState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(
          'Inventory Setup',
          'Configure your inventory tracking',
          isMobile,
        ),
        const SizedBox(height: 40),
        _buildSwitchCard(
          'Enable Inventory Tracking',
          'Track ingredients and stock levels in real-time',
          _inventoryEnabled,
          (v) => setState(() => _inventoryEnabled = v),
        ),
        const SizedBox(height: 24),
        state is InventorySetupSaving
            ? const Center(child: AppLoader())
            : const SizedBox.shrink(),
        const SizedBox(height: 8),
        Opacity(
          opacity: _inventoryEnabled ? 1.0 : 0.5,
          child: AbsorbPointer(
            absorbing: !_inventoryEnabled,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Low Stock Alerts',
                    style: GoogleFonts.lato(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Alert when quantity falls below',
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(label: '10'),
                  const SizedBox(height: 12),
                  Text(
                    'You\'ll receive notifications when items reach this level',
                    style: GoogleFonts.lato(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        _buildNextButton(),
        if (isMobile) const SizedBox(height: 20),
        if (isMobile) _buildInventoryTip(),
      ],
    );
  }

  Widget _buildStep6(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(
          'POS Customization',
          'Configure your POS preferences',
          isMobile,
        ),
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Text(
                'Theme',
                style: GoogleFonts.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              _buildRadioOption('Dark'),
              _buildRadioOption('Light'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _buildSwitchCard(
          'Table Management',
          'Manage dine-in tables and orders',
          _tableManagementEnabled,
          (v) => setState(() => _tableManagementEnabled = v),
        ),
        const SizedBox(height: 12),
        _buildSwitchCard(
          'Enable Online Orders',
          'Accept orders from web and mobile',
          _onlineOrdersEnabled,
          (v) => setState(() => _onlineOrdersEnabled = v),
        ),
        const SizedBox(height: 12),
        _buildSwitchCard(
          'Kitchen Display System',
          'Show orders on kitchen screens',
          _kdsEnabled,
          (v) => setState(() => _kdsEnabled = v),
        ),
        const SizedBox(height: 40),
        _buildNextButton(),
      ],
    );
  }

  Widget _buildStep7(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(
          'Review & Confirm',
          "Everything looks good? Let's launch your POS!",
          isMobile,
        ),
        const SizedBox(height: 40),
        _buildReviewItem('Business Details'),
        _buildReviewItem('Branch Setup'),
        _buildReviewItem('Menu Configuration'),
        _buildReviewItem('Payment Methods'),
        _buildReviewItem('Inventory Tracking'),
        _buildReviewItem('POS Customization'),
        const SizedBox(height: 40),
        Align(
          alignment: Alignment.centerRight,
          child: SizedBox(
            width: 120,
            height: 45,
            child: ElevatedButton(
              onPressed: _validateAndNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Launch',
                style: GoogleFonts.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep8(bool isMobile) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('🎉', style: TextStyle(fontSize: isMobile ? 60 : 80)),
          const SizedBox(height: 30),
          Text(
            'Setup Completed',
            style: GoogleFonts.lato(
              fontSize: isMobile ? 28 : 36,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Your POS is ready. Start managing orders seamlessly.',
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 50),
          SizedBox(
            width: 220,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                context.read<OnboardingBloc>().add(MarkOnboardingAsShown());
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Go To Dashboard',
                style: GoogleFonts.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeading(String title, String subtitle, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            fontSize: isMobile ? 28 : 32,
            fontWeight: FontWeight.w900,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildNextButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: SizedBox(
        width: 100,
        height: 45,
        child: ElevatedButton(
          onPressed: _validateAndNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.redColor,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            'Next',
            style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildAddButton({VoidCallback? onTap, IconData icon = Icons.add}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.redColor.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.redColor, size: 24),
      ),
    );
  }

  Widget _buildPaymentCard(
    IconData icon,
    String label,
    Color color, {
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.05) : const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getPaymentIcon(String value) {
    switch (value) {
      case 'cash':
        return Icons.money;
      case 'card':
        return Icons.credit_card;
      case 'upi':
        return Icons.qr_code_scanner;
      case 'digital_wallets':
        return Icons.account_balance_wallet_outlined;
      case 'online_gateway':
        return Icons.language;
      default:
        return Icons.payment;
    }
  }

  Color _getPaymentColor(String value) {
    switch (value) {
      case 'cash':
        return Colors.green;
      case 'card':
        return Colors.black;
      case 'upi':
        return Colors.orange;
      case 'digital_wallets':
        return Colors.blue;
      case 'online_gateway':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  Widget _buildSwitchCard(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.lato(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildRadioOption(String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: _selectedTheme,
          onChanged: (v) => setState(() => _selectedTheme = v!),
          activeColor: Colors.grey[700],
        ),
        Text(value, style: GoogleFonts.lato(fontSize: 14)),
      ],
    );
  }

  Widget _buildReviewItem(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.green, size: 24),
          const SizedBox(width: 12),
          Text(
            title,
            style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          Icon(Icons.edit_outlined, color: Colors.blue[400], size: 22),
        ],
      ),
    );
  }

  Widget _buildInventoryTip() {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF5FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What’s Tracked',
            style: GoogleFonts.lato(
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 10),
          _buildTipPoint('Real-time stock updates with each sale'),
          const SizedBox(height: 8),
          _buildTipPoint('Low stock alerts and notifications'),
          const SizedBox(height: 8),
          _buildTipPoint('Inventory reports and analytics'),
        ],
      ),
    );
  }

  Widget _buildTipPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check, color: Colors.blue, size: 14),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.lato(
              fontSize: 12,
              color: Colors.blue[900],
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildListItem({
    required String title,
    required String subtitle,
    required String price,
    required String tax,
    VoidCallback? onDelete,
    VoidCallback? onEdit,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.lato(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              price,
              style: GoogleFonts.lato(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              tax,
              style: GoogleFonts.lato(fontWeight: FontWeight.bold),
            ),
          ),
          GestureDetector(
            onTap: onEdit,
            child: Icon(Icons.edit_outlined, color: Colors.blue[400], size: 20),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onDelete,
            child: const Icon(
              Icons.delete_outline,
              color: AppColors.redColor,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckbox(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey[400]!, width: 1.5),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 13, color: Colors.grey[700]),
        ),
      ],
    );
  }

  Widget _buildTimePickerField({
    required String label,
    TimeOfDay? time,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              time == null ? label : time.format(context),
              style: GoogleFonts.lato(
                color: time == null ? Colors.grey[600] : Colors.black,
                fontSize: 14,
              ),
            ),
            const Icon(Icons.access_time, color: Colors.black54, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    TextEditingController? controller,
    bool showError = false,
    String? errorText,
    void Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8),
            border: showError
                ? Border.all(color: AppColors.redColor, width: 1)
                : null,
          ),
          child: TextFormField(
            controller: controller,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: label,
              hintStyle: GoogleFonts.lato(
                color: Colors.grey[500],
                fontSize: 14,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
        if (showError && errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText,
            style: GoogleFonts.lato(color: AppColors.redColor, fontSize: 12),
          ),
        ],
      ],
    );
  }

  Widget _buildDropdownField({required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: Text(
            label,
            style: GoogleFonts.lato(color: Colors.grey[500], fontSize: 14),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          items: const [],
          onChanged: (value) {},
        ),
      ),
    );
  }
}
