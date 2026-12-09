import 'package:e_commerce/features/auth/domain/repo/auth_repo.dart';

class CheckAuthStatusUseCase {
  final AuthRepo _authRepo;

  CheckAuthStatusUseCase(this._authRepo);

  Future<bool> call() async {
    return await _authRepo.isLoggedIn();
  }
}
