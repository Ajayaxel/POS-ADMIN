import '../entities/register_form_data_entity.dart';
import '../repository/pos_repository.dart';

class GetRegisterFormDataUseCase {
  final PosRepository repository;

  GetRegisterFormDataUseCase(this.repository);

  Future<RegisterFormDataEntity> call(String uniqueId) {
    return repository.getRegisterFormData(uniqueId);
  }
}
