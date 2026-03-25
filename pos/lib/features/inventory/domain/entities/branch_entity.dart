import 'package:equatable/equatable.dart';

class BranchEntity extends Equatable {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;
  final String? openingTime;
  final String? closingTime;
  final bool isActive;

  const BranchEntity({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
    this.openingTime,
    this.closingTime,
    required this.isActive,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    address,
    openingTime,
    closingTime,
    isActive,
  ];
}
