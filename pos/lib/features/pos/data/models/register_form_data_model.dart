import '../../domain/entities/register_form_data_entity.dart';

class RegisterBranchModel extends RegisterBranchEntity {
  RegisterBranchModel({required super.id, required super.name});

  factory RegisterBranchModel.fromJson(Map<String, dynamic> json) {
    return RegisterBranchModel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class RegisterFormDataModel extends RegisterFormDataEntity {
  RegisterFormDataModel({required super.branches});

  factory RegisterFormDataModel.fromJson(Map<String, dynamic> json) {
    return RegisterFormDataModel(
      branches: json['branches'] != null
          ? (json['branches'] as List)
                .map((b) => RegisterBranchModel.fromJson(b))
                .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'branches': (branches as List<RegisterBranchModel>)
          .map((b) => b.toJson())
          .toList(),
    };
  }
}
