import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/user/domain/entities/user_entity.dart';
import 'package:e_commerce/features/user/domain/repos/user_repo.dart';

class UserRepoImpl implements UserRepo {
  @override
  Future<Either<Failure, UserEntity>> getCachedProfile() {
    throw UnimplementedError();
  }
}
