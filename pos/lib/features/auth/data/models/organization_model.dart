import 'package:pos/features/auth/domain/entities/organization_entity.dart';

class OrganizationModel extends OrganizationEntity {
  const OrganizationModel({
    required super.id,
    required super.uniqueId,
    required super.name,
    required super.email,
    required super.domain,
    required super.tenantUrl,
    required super.currency,
    required super.language,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    return OrganizationModel(
      id: json['id'],
      uniqueId: json['unique_id'],
      name: json['name'],
      email: json['email'],
      domain: json['domain'],
      tenantUrl: json['tenant_url'],
      currency: json['currency'],
      language: json['language'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'unique_id': uniqueId,
      'name': name,
      'email': email,
      'domain': domain,
      'tenant_url': tenantUrl,
      'currency': currency,
      'language': language,
    };
  }
}
