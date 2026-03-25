import 'package:pos/features/auth/domain/repository/auth_repository.dart';

class AuthStatusResult {
  final String? token;
  final String? uniqueId;

  AuthStatusResult({this.token, this.uniqueId});

  bool get isAuthenticated => token != null && uniqueId != null;
}

class CheckAuthStatusUseCase {
  final AuthRepository repository;

  CheckAuthStatusUseCase(this.repository);

  Future<AuthStatusResult> execute() async {
    final token = await repository.getToken();
    final uniqueId = await repository.getUniqueId();
    return AuthStatusResult(token: token, uniqueId: uniqueId);
  }
}
