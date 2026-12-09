import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/auth/domain/repo/auth_repo.dart';
import 'package:e_commerce/features/user/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

class SignInUseCase {
  final AuthRepo _authRepo;

  SignInUseCase(this._authRepo);

  Future<Either<Failure, UserEntity>> call(SignInParams params) async {
    return await _authRepo.signIn(params);
  }
}

class SignInParams extends Equatable {
  final String email;
  final String password;
  const SignInParams({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
}
