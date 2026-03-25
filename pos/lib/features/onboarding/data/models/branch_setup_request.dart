import 'package:equatable/equatable.dart';

class BranchSetupRequest extends Equatable {
  final String
  branchName; // Note: API says "business_name" but screen shows "Branch Name"
  final String branchAddress;
  final String branchPhone;
  final String openingTime;
  final String closingTime;

  const BranchSetupRequest({
    required this.branchName,
    required this.branchAddress,
    required this.branchPhone,
    required this.openingTime,
    required this.closingTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'business_name': branchName, // Mapping based on user's provided JSON keys
      'branch_address': branchAddress,
      'branch_phone': branchPhone,
      'opening_time': openingTime,
      'closing_time': closingTime,
    };
  }

  @override
  List<Object?> get props => [
    branchName,
    branchAddress,
    branchPhone,
    openingTime,
    closingTime,
  ];
}
