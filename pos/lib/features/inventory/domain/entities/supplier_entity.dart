import 'package:equatable/equatable.dart';

class SupplierEntity extends Equatable {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;
  final int? branchId;

  const SupplierEntity({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
    this.branchId,
  });

  @override
  List<Object?> get props => [id, name, email, phone, address, branchId];
}
