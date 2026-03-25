import 'package:equatable/equatable.dart';

class OrganizationEntity extends Equatable {
  final int id;
  final String uniqueId;
  final String name;
  final String email;
  final String domain;
  final String tenantUrl;
  final String currency;
  final String language;

  const OrganizationEntity({
    required this.id,
    required this.uniqueId,
    required this.name,
    required this.email,
    required this.domain,
    required this.tenantUrl,
    required this.currency,
    required this.language,
  });

  @override
  List<Object?> get props => [
    id,
    uniqueId,
    name,
    email,
    domain,
    tenantUrl,
    currency,
    language,
  ];
}
