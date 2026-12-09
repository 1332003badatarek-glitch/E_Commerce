import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:e_commerce/features/user/domain/entities/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> signIn(SignInParams signInParams);
  Future<Either<Failure, UserEntity>> signUp(SignUpParams signUpParams);
  Future<Either<Failure, Unit>> signOut();
  Future<bool> isLoggedIn();
}
