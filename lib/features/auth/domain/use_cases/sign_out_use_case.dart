import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/auth/domain/repo/auth_repo.dart';

class SignOutUseCase {
  final AuthRepo _authRepo;

  SignOutUseCase(this._authRepo);

  Future<Either<Failure, Unit>> call() async {
    return await _authRepo.signOut();
  }
}
