class ApiConstants {
  ApiConstants._(); // Private constructor to prevent instantiation

  static const String baseUrl = "http://192.168.0.67:8000";
  static const String menus = "/admin/menu/menus";
  static const String posGeneralData = "/admin/pos-view/general-data";
  static const String posCategoriesWithItems =
      "/admin/pos-view/categories-with-items";
  static const String posOrdersByBranch = "/admin/pos-view/orders-by-branch";
}
