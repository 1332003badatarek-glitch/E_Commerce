import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/cache/cache_constants.dart';
import 'package:e_commerce/core/cache/local_storage_interface.dart';
import 'package:e_commerce/core/cache/secure_storage_interface.dart';
import 'package:e_commerce/core/errors/error_handler.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/auth/data/data_sources/remote/auth_api_service.dart';
import 'package:e_commerce/features/auth/data/models/auth_response_model.dart';
import 'package:e_commerce/features/auth/data/models/sign_in_request_body.dart';
import 'package:e_commerce/features/auth/data/models/sign_up_request_body.dart';
import 'package:e_commerce/features/auth/domain/repo/auth_repo.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:e_commerce/features/user/data/models/user_model.dart';
import 'package:e_commerce/features/user/domain/entities/user_entity.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthApiService _authApiService;
  final SecureStorage _secureStorage;
  final LocalStorage _localStorage;

  AuthRepoImpl(this._authApiService, this._secureStorage, this._localStorage);

  @override
  Future<Either<Failure, UserEntity>> signIn(SignInParams signInParams) async {
    try {
      final requestBody = SignInRequestBody(
        email: signInParams.email,
        password: signInParams.password,
      );

      final response = await _authApiService.signIn(requestBody);

      await _handleSuccessfulAuth(response);

      return Right(response.user!.toEntity());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUp(SignUpParams signUpParams) async {
    try {
      final requestBody = SignUpRequestBody(
        name: signUpParams.name,
        email: signUpParams.email,
        password: signUpParams.password,
        rePassword: signUpParams.rePassword,
        phone: signUpParams.phone,
      );

      final response = await _authApiService.signUp(requestBody);

      await _handleSuccessfulAuth(response);

      return Right(response.user!.toEntity());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await _secureStorage.removeSecureData(key: CacheConstants.token);
      await _localStorage.removeData(key: CacheConstants.cachedUser);

      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await _secureStorage.getSecureData(CacheConstants.token);
    final cachedUser = _localStorage.getData(key: CacheConstants.cachedUser);
    return token != null && token.trim().isNotEmpty && cachedUser != null;
  }

  Future<void> _handleSuccessfulAuth(AuthResponseModel response) async {
    if (response.token == null || response.token!.trim().isEmpty) {
      throw const ServerException(
        message: 'Received empty or invalid token from server.',
      );
    }

    if (response.user == null) {
      throw const ServerException(
        message: 'User data is missing from server response.',
      );
    }

    await _secureStorage.saveSecureData(
      key: CacheConstants.token,
      value: response.token!,
    );

    await _localStorage.saveData(
      key: CacheConstants.cachedUser,
      value: jsonEncode(response.user!.toJson()),
    );
  }
}
