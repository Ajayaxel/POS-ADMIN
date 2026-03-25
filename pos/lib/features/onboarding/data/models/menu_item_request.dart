class MenuItemRequest {
  final String name;
  final String? variant;
  final double tax;
  final double price;
  final int categoryId;
  final bool isActive;

  MenuItemRequest({
    required this.name,
    this.variant,
    required this.tax,
    required this.price,
    required this.categoryId,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'variant': variant,
      'tax': tax,
      'price': price,
      'menu_item_category_id': categoryId, // Changed to match response field
      'is_active': isActive,
    };
  }
}
