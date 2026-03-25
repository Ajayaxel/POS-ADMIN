import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/menus/domain/repositories/menus_repository.dart';
import 'package:pos/features/menus/domain/usecases/menu_params.dart';

class UpdateMenu {
  final MenusRepository repository;

  UpdateMenu(this.repository);

  Future<Either<Failure, void>> call(String uniqueId, MenuParams params) async {
    return await repository.updateMenu(uniqueId, params);
  }
}
