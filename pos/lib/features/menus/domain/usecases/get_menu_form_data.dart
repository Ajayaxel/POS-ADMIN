import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/menus/domain/entities/menu_form_data_entity.dart';
import 'package:pos/features/menus/domain/repositories/menus_repository.dart';

class GetMenuFormData {
  final MenusRepository repository;

  GetMenuFormData(this.repository);

  Future<Either<Failure, MenuFormDataEntity>> call(String uniqueId) async {
    return await repository.getMenuFormData(uniqueId);
  }
}
