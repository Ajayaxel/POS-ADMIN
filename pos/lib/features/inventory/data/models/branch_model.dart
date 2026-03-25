import 'package:pos/features/inventory/domain/entities/branch_entity.dart';

class BranchModel extends BranchEntity {
  const BranchModel({
    required super.id,
    required super.name,
    super.email,
    super.phone,
    super.address,
    super.openingTime,
    super.closingTime,
    required super.isActive,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      openingTime: json['opening_time'],
      closingTime: json['closing_time'],
      isActive: json['is_active'] == true || json['is_active'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'opening_time': openingTime,
      'closing_time': closingTime,
      'is_active': isActive,
    };
  }
}
