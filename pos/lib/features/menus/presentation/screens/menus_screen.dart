import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/core/utils/widgets/app_toast.dart';
import 'package:pos/core/utils/widgets/delete_dialog.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_option_entity.dart';
import 'package:pos/features/menus/presentation/bloc/menus_bloc.dart';
import 'package:pos/features/menus/presentation/bloc/menus_event.dart';
import 'package:pos/features/menus/presentation/bloc/menus_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:pos/features/menus/presentation/widgets/create_menu_stepper.dart';
import 'package:pos/features/menus/presentation/widgets/create_item_stepper.dart';
import 'package:pos/features/menus/presentation/widgets/create_category_stepper.dart';
import 'package:pos/features/menus/presentation/widgets/create_option_stepper.dart';
import 'package:intl/intl.dart';

class MenusScreen extends StatefulWidget {
  const MenusScreen({super.key});

  @override
  State<MenusScreen> createState() => _MenusScreenState();
}

class _MenusScreenState extends State<MenusScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['Menu', 'Items', 'Categories', 'Options'];
  bool _isCreatingMenu = false;
  MenuEntity? _editingMenu;
  bool _isCreatingItem = false;
  MenuItemEntity? _editingItem;
  bool _isCreatingCategory = false;
  MenuCategoryEntity? _editingCategory;
  bool _isCreatingOption = false;
  MenuOptionEntity? _editingOption;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  String? _getUniqueId() {
    final authState = context.read<AuthBloc>().state;
    if (authState is LoginSuccess) return authState.uniqueId;
    if (authState is Authenticated) return authState.uniqueId;
    if (authState is FindOrganizationSuccess) {
      return authState.organization.uniqueId;
    }
    return null;
  }

  void _fetchData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      if (_selectedTabIndex == 0) {
        context.read<MenusBloc>().add(FetchMenus(uniqueId));
      } else if (_selectedTabIndex == 1) {
        context.read<MenusBloc>().add(FetchMenuItems(uniqueId));
      } else if (_selectedTabIndex == 2) {
        context.read<MenusBloc>().add(FetchCategories(uniqueId));
      } else if (_selectedTabIndex == 3) {
        context.read<MenusBloc>().add(FetchOptions(uniqueId));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopBar(),
          const SizedBox(height: 32),
          if (!_isCreatingMenu &&
              !_isCreatingItem &&
              !_isCreatingCategory &&
              !_isCreatingOption) ...[
            _buildTabAndActionRow(),
            const SizedBox(height: 24),
          ],
          Expanded(
            child: BlocConsumer<MenusBloc, MenusState>(
              listener: (context, state) {
                if (state is MenusActionSuccess) {
                  AppToast.showSuccess(context, state.message);
                  setState(() {
                    _isCreatingMenu = false;
                    _editingMenu = null;
                    _isCreatingItem = false;
                    _editingItem = null;
                    _isCreatingCategory = false;
                    _editingCategory = null;
                    _isCreatingOption = false;
                    _editingOption = null;
                  });
                  _fetchData(); // Refresh data after success
                } else if (state is MenusError) {
                  AppToast.showError(context, state.message);
                }
              },
              builder: (context, state) {
                if (_isCreatingMenu) {
                  final uid = _getUniqueId();
                  return CreateMenuStepper(
                    uniqueId: uid ?? '',
                    menu: _editingMenu,
                    onBack: () {
                      setState(() {
                        _isCreatingMenu = false;
                        _editingMenu = null;
                      });
                    },
                  );
                }

                if (_isCreatingItem) {
                  final uid = _getUniqueId();
                  return CreateItemStepper(
                    uniqueId: uid ?? '',
                    item: _editingItem,
                    onBack: () {
                      setState(() {
                        _isCreatingItem = false;
                        _editingItem = null;
                      });
                    },
                  );
                }

                if (_isCreatingCategory) {
                  final uid = _getUniqueId();
                  return CreateCategoryStepper(
                    uniqueId: uid ?? '',
                    category: _editingCategory,
                    onBack: () {
                      setState(() {
                        _isCreatingCategory = false;
                        _editingCategory = null;
                      });
                    },
                  );
                }

                if (_isCreatingOption) {
                  final uid = _getUniqueId();
                  return CreateOptionStepper(
                    uniqueId: uid ?? '',
                    option: _editingOption,
                    onBack: () {
                      setState(() {
                        _isCreatingOption = false;
                        _editingOption = null;
                      });
                    },
                  );
                }

                if (state is MenusLoading) {
                  return const Center(child: AppLoader());
                }

                if (state is MenusLoaded) {
                  if (_selectedTabIndex == 0) {
                    return _buildMenusTable(state.menus ?? []);
                  } else if (_selectedTabIndex == 1) {
                    return _buildItemsTable(state.items ?? []);
                  } else if (_selectedTabIndex == 2) {
                    return _buildCategoriesTable(state.categories ?? []);
                  } else if (_selectedTabIndex == 3) {
                    return _buildOptionsTable(state.options ?? []);
                  }
                }

                if (state is MenusError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _fetchData,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                return const Center(child: AppLoader());
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Menus',
          style: GoogleFonts.lato(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Row(
          children: [
            Container(
              width: 300,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6FA),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  hintText: 'Search',
                  hintStyle: GoogleFonts.lato(color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6FA),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: 'All',
                  items: ['All']
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            'Filter: $e',
                            style: GoogleFonts.lato(fontSize: 14),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {},
                  icon: const Icon(Icons.keyboard_arrow_down),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTabAndActionRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6FA),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: List.generate(_tabs.length, (index) {
              bool isSelected = _selectedTabIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedTabIndex = index);
                  _fetchData();
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: isSelected
                        ? Border.all(color: AppColors.redColor, width: 1.5)
                        : Border.all(color: Colors.transparent, width: 1.5),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : [],
                  ),
                  child: Text(
                    _tabs[index],
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w600,
                      color: isSelected
                          ? AppColors.redColor
                          : const Color(0xFF828282),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            final uid = _getUniqueId();
            if (uid != null) {
              if (_selectedTabIndex == 0) {
                setState(() {
                  _isCreatingMenu = true;
                  _editingMenu = null;
                });
              } else if (_selectedTabIndex == 1) {
                setState(() {
                  _isCreatingItem = true;
                  _editingItem = null;
                });
              } else if (_selectedTabIndex == 2) {
                setState(() {
                  _isCreatingCategory = true;
                  _editingCategory = null;
                });
              } else if (_selectedTabIndex == 3) {
                setState(() {
                  _isCreatingOption = true;
                  _editingOption = null;
                });
              }
              // Add other creation dialogs here for Items, Categories, etc.
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.redColor,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 0,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                _getCreateButtonText(),
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getCreateButtonText() {
    switch (_selectedTabIndex) {
      case 0:
        return 'Create Menu';
      case 1:
        return 'Create Item';
      case 2:
        return 'Create Category';
      case 3:
        return 'Create Option';
      default:
        return 'Create';
    }
  }

  Widget _buildMenusTable(List<MenuEntity> menus) {
    return _buildTableWrapper(
      header: Row(
        children: [
          _buildHeaderCell('Name', flex: 2),
          _buildHeaderCell('Branches', flex: 2),
          _buildHeaderCell('Visible', flex: 1),
          _buildHeaderCell('Status', flex: 1),
          _buildHeaderCell('Items', flex: 1),
          _buildHeaderCell('Created At', flex: 2),
          _buildHeaderCell('Action', flex: 2, alignment: Alignment.centerRight),
        ],
      ),
      itemCount: menus.length,
      itemBuilder: (context, index) {
        final menu = menus[index];
        final branchesText = menu.branches.map((b) => b.name).join(', ');
        return _buildRowWrapper(
          children: [
            _buildDataCell(menu.name, flex: 2),
            _buildDataCell(
              branchesText.isEmpty ? 'All Branches' : branchesText,
              flex: 2,
            ),
            _buildStatusCell(
              menu.isOnlineVisibility ? 'Yes' : 'No',
              menu.isOnlineVisibility,
              flex: 1,
            ),
            _buildStatusCell(
              menu.isMenuStatus ? 'Active' : 'Inactive',
              menu.isMenuStatus,
              flex: 1,
            ),
            _buildDataCell(menu.menuItemsCount.toString(), flex: 1),
            _buildDataCell(_formatDate(menu.createdAt), flex: 2),
            _buildActionCell(
              flex: 2,
              onEdit: () {
                final uid = _getUniqueId();
                if (uid != null) {
                  setState(() {
                    _isCreatingMenu = true;
                    _editingMenu = menu;
                  });
                }
              },
              onDelete: () => DeleteDialog.show(
                context,
                title: 'Delete Menu',
                content: 'Are you sure you want to delete this menu?',
                onConfirm: () {
                  final uid = _getUniqueId();
                  if (uid != null) {
                    context.read<MenusBloc>().add(
                      DeleteMenu(uniqueId: uid, menuId: menu.id),
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildItemsTable(List<MenuItemEntity> items) {
    return _buildTableWrapper(
      header: Row(
        children: [
          _buildHeaderCell('Image', flex: 1),
          _buildHeaderCell('Name', flex: 3),
          _buildHeaderCell('Price', flex: 2),
          _buildHeaderCell('Stock', flex: 1),
          _buildHeaderCell('Status', flex: 2),
          _buildHeaderCell('Created At', flex: 3),
          _buildHeaderCell('Action', flex: 2, alignment: Alignment.centerRight),
        ],
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildRowWrapper(
          children: [
            _buildImageCell(item.imageFullPath, flex: 1),
            _buildDataCell(item.name, flex: 3),
            _buildDataCell(item.price, flex: 2),
            _buildDataCell(item.quantity.toString(), flex: 1),
            _buildStatusCell(
              item.isActive ? 'Active' : 'Inactive',
              item.isActive,
              flex: 2,
            ),
            _buildDataCell(_formatDate(item.createdAt), flex: 3),
            _buildActionCell(
              flex: 2,
              onEdit: () {
                final uid = _getUniqueId();
                if (uid != null) {
                  setState(() {
                    _isCreatingItem = true;
                    _editingItem = item;
                  });
                }
              },
              onDelete: () => DeleteDialog.show(
                context,
                title: 'Delete Item',
                content: 'Are you sure you want to delete this item?',
                onConfirm: () {
                  final uid = _getUniqueId();
                  if (uid != null) {
                    context.read<MenusBloc>().add(
                      DeleteMenuItem(uniqueId: uid, itemId: item.id),
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoriesTable(List<MenuCategoryEntity> categories) {
    return _buildTableWrapper(
      header: Row(
        children: [
          _buildHeaderCell('Name', flex: 4),
          _buildHeaderCell('Status', flex: 2),
          _buildHeaderCell('Created At', flex: 4),
          _buildHeaderCell('Action', flex: 2, alignment: Alignment.centerRight),
        ],
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final cat = categories[index];
        return _buildRowWrapper(
          children: [
            _buildDataCell(cat.name, flex: 4),
            _buildStatusCell(
              cat.isActive ? 'Active' : 'Inactive',
              cat.isActive,
              flex: 2,
            ),
            _buildDataCell(_formatDate(cat.createdAt), flex: 4),
            _buildActionCell(
              flex: 2,
              onEdit: () {
                setState(() {
                  _isCreatingCategory = true;
                  _editingCategory = cat;
                });
              },
              onDelete: () => DeleteDialog.show(
                context,
                title: 'Delete Category',
                content: 'Are you sure you want to delete this category?',
                onConfirm: () {
                  final uid = _getUniqueId();
                  if (uid != null) {
                    context.read<MenusBloc>().add(
                      DeleteCategory(uniqueId: uid, categoryId: cat.id),
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildOptionsTable(List<MenuOptionEntity> options) {
    return _buildTableWrapper(
      header: Row(
        children: [
          _buildHeaderCell('Name', flex: 3),
          _buildHeaderCell('Type', flex: 2),
          _buildHeaderCell('Required', flex: 2),
          _buildHeaderCell('Values', flex: 3),
          _buildHeaderCell('Action', flex: 2, alignment: Alignment.centerRight),
        ],
      ),
      itemCount: options.length,
      itemBuilder: (context, index) {
        final opt = options[index];
        final values = opt.values.map((v) => v.label).join(', ');
        return _buildRowWrapper(
          children: [
            _buildDataCell(opt.name, flex: 3),
            _buildDataCell(opt.type, flex: 2),
            _buildStatusCell(
              opt.required ? 'Yes' : 'No',
              opt.required,
              flex: 2,
            ),
            _buildDataCell(values, flex: 3),
            _buildActionCell(
              flex: 2,
              onEdit: () {
                setState(() {
                  _isCreatingOption = true;
                  _editingOption = opt;
                });
              },
              onDelete: () => DeleteDialog.show(
                context,
                title: 'Delete Option',
                content: 'Are you sure you want to delete this option?',
                onConfirm: () {
                  final uid = _getUniqueId();
                  if (uid != null) {
                    context.read<MenusBloc>().add(
                      DeleteOption(uniqueId: uid, optionId: opt.id),
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTableWrapper({
    required Widget header,
    required int itemCount,
    required IndexedWidgetBuilder itemBuilder,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            decoration: const BoxDecoration(
              color: Color(0xFFF8F9FB),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: header,
          ),
          Expanded(
            child: itemCount == 0
                ? const Center(child: Text('No data found'))
                : ListView.builder(
                    itemCount: itemCount,
                    itemBuilder: itemBuilder,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRowWrapper({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(children: children),
    );
  }

  Widget _buildHeaderCell(
    String label, {
    int flex = 1,
    Alignment alignment = Alignment.centerLeft,
  }) {
    return Expanded(
      flex: flex,
      child: Container(
        alignment: alignment,
        child: Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildDataCell(String value, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        value,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.lato(color: const Color(0xFF8C8C8C), fontSize: 14),
      ),
    );
  }

  Widget _buildStatusCell(String label, bool isActive, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFFE6FFF1)
                  : const Color(0xFFFFF1F0),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              label,
              style: GoogleFonts.lato(
                color: isActive
                    ? const Color(0xFF52C41A)
                    : const Color(0xFFF5222D),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCell({
    int flex = 2,
    VoidCallback? onEdit,
    VoidCallback? onDelete,
  }) {
    return Expanded(
      flex: flex,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined, color: Colors.blue, size: 20),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCell(String? imageUrl, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xFFF0F2F5),
          ),
          clipBehavior: Clip.antiAlias,
          child: imageUrl != null && imageUrl.isNotEmpty
              ? Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.image_outlined,
                    color: Colors.grey,
                    size: 20,
                  ),
                )
              : const Icon(Icons.image_outlined, color: Colors.grey, size: 20),
        ),
      ),
    );
  }

  String _formatDate(String dateStr) {
    try {
      final dateTime = DateTime.parse(dateStr);
      return DateFormat('yyyy-MM-dd hh:mm a').format(dateTime);
    } catch (e) {
      return dateStr;
    }
  }
}
