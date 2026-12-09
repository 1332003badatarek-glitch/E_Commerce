import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/auth/domain/repo/auth_repo.dart';
import 'package:e_commerce/features/user/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

class SignUpUseCase {
  final AuthRepo _authRepo;

  SignUpUseCase(this._authRepo);

  Future<Either<Failure, UserEntity>> call(SignUpParams params) async {
    return await _authRepo.signUp(params);
  }
}

class SignUpParams extends Equatable {
  final String name;
  final String email;
  final String password;
  final String rePassword;
  final String phone;

  const SignUpParams({
    required this.name,
    required this.email,
    required this.password,
    required this.rePassword,
    required this.phone,
  });

  @override
  List<Object?> get props => [name, email, password, rePassword, phone];
}
