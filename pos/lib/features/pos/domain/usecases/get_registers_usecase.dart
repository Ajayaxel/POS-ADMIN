import '../entities/register_entity.dart';
import '../repository/pos_repository.dart';

class GetRegistersUseCase {
  final PosRepository repository;

  GetRegistersUseCase(this.repository);

  Future<List<RegisterEntity>> call(String uniqueId) {
    return repository.getRegisters(uniqueId);
  }
}
