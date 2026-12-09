import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce/core/cache/cache_constants.dart';
import 'package:e_commerce/core/cache/local_storage_interface.dart';
import 'package:e_commerce/core/cache/secure_storage_interface.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/auth/data/data_sources/remote/auth_api_service.dart';
import 'package:e_commerce/features/auth/data/models/auth_response_model.dart';
import 'package:e_commerce/features/auth/data/models/sign_in_request_body.dart';
import 'package:e_commerce/features/auth/data/models/sign_up_request_body.dart';
import 'package:e_commerce/features/auth/data/repo/auth_repo_ipml.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:e_commerce/features/user/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateMocks([AuthApiService, SecureStorage, LocalStorage])
import 'auth_repo_impl_test.mocks.dart';

void main() {
  late AuthRepoImpl authRepoImpl;
  late MockAuthApiService mockAuthApiService;
  late MockSecureStorage mockSecureStorage;
  late MockLocalStorage mockLocalStorage;

  const tName = 'Ahmed Mohamed';
  const tEmail = 'test@gmail.com';
  const tPassword = 'Password123';
  const tRePassword = 'Password123';
  const tPhone = '01220194499';
  const tToken = 'valid_token_123';

  const tSignInParams = SignInParams(
    email: tEmail,
    password: tPassword,
  );

  const tSignUpParams = SignUpParams(
    name: tName,
    email: tEmail,
    password: tPassword,
    rePassword: tRePassword,
    phone: tPhone,
  );

  final tUserModel = UserModel(name: tName, email: tEmail, role: 'user');
  final tUserEntity = tUserModel.toEntity();
  final tSerializedUser = jsonEncode(tUserModel.toJson());

  final tAuthResponse = AuthResponseModel(
    message: 'Success',
    token: tToken,
    user: tUserModel,
  );

  void setUpMockStorageSuccess() {
    when(
      mockSecureStorage.saveSecureData(
        key: anyNamed('key'),
        value: anyNamed('value'),
      ),
    ).thenAnswer((_) async {});

    when(
      mockLocalStorage.saveData(
        key: anyNamed('key'),
        value: anyNamed('value'),
      ),
    ).thenAnswer((_) async => true);
  }

  void setUpMockSignInSuccess([AuthResponseModel? response]) {
    when(
      mockAuthApiService.signIn(any),
    ).thenAnswer((_) async => response ?? tAuthResponse);
  }

  void setUpMockSignUpSuccess([AuthResponseModel? response]) {
    when(
      mockAuthApiService.signUp(any),
    ).thenAnswer((_) async => response ?? tAuthResponse);
  }

  setUp(() {
    mockAuthApiService = MockAuthApiService();
    mockSecureStorage = MockSecureStorage();
    mockLocalStorage = MockLocalStorage();

    authRepoImpl = AuthRepoImpl(
      mockAuthApiService,
      mockSecureStorage,
      mockLocalStorage,
    );
  });

  group('AuthRepoImpl - signIn', () {
    test(
      'should return [UserEntity] and cache token and user locally when remote call succeeds',
      () async {
        // Arrange
        setUpMockSignInSuccess();
        setUpMockStorageSuccess();

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        expect(result, Right(tUserEntity));

        verify(
          mockAuthApiService.signIn(
            argThat(
              isA<SignInRequestBody>()
                  .having((r) => r.email, 'email', tEmail)
                  .having((r) => r.password, 'password', tPassword),
            ),
          ),
        ).called(1);

        verify(
          mockSecureStorage.saveSecureData(
            key: CacheConstants.token,
            value: tToken,
          ),
        ).called(1);

        verify(
          mockLocalStorage.saveData(
            key: CacheConstants.cachedUser,
            value: tSerializedUser,
          ),
        ).called(1);

        verifyNoMoreInteractions(mockAuthApiService);
        verifyNoMoreInteractions(mockSecureStorage);
        verifyNoMoreInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [NetworkFailure] when network connection fails',
      () async {
        // Arrange
        when(mockAuthApiService.signIn(any)).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/signin'),
            type: DioExceptionType.connectionError,
          ),
        );

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<NetworkFailure>());
            expect(
              failure.message,
              'Connection error, please check your internet connection',
            );
          },
          (_) => fail('Expected Left<NetworkFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signIn(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [ServerFailure] with status code when server returns a bad response',
      () async {
        // Arrange
        when(mockAuthApiService.signIn(any)).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/signin'),
            response: Response(
              requestOptions: RequestOptions(path: '/signin'),
              statusCode: 400,
              data: {'message': 'Invalid email or password'},
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<ServerFailure>());
            expect(failure.message, 'Invalid email or password');
            expect(failure.statusCode, 400);
          },
          (_) => fail('Expected Left<ServerFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signIn(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [ServerFailure] and not cache data when token is null or empty',
      () async {
        // Arrange
        final emptyTokenResponse = AuthResponseModel(
          message: 'Success',
          token: '   ',
          user: tUserModel,
        );
        setUpMockSignInSuccess(emptyTokenResponse);

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<ServerFailure>());
            expect(
              failure.message,
              'Received empty or invalid token from server.',
            );
          },
          (_) => fail('Expected Left<ServerFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signIn(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [ServerFailure] and not cache data when user data is missing in response',
      () async {
        // Arrange
        final missingUserResponse = AuthResponseModel(
          message: 'Success',
          token: tToken,
          user: null,
        );
        setUpMockSignInSuccess(missingUserResponse);

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<ServerFailure>());
            expect(
              failure.message,
              'User data is missing from server response.',
            );
          },
          (_) => fail('Expected Left<ServerFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signIn(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [CacheFailure] and abort subsequent operations when secure storage fails',
      () async {
        // Arrange
        setUpMockSignInSuccess();
        when(
          mockSecureStorage.saveSecureData(
            key: anyNamed('key'),
            value: anyNamed('value'),
          ),
        ).thenThrow(const CacheException('Failed to save securely'));

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<CacheFailure>());
            expect(failure.message, 'Failed to save securely');
          },
          (_) => fail('Expected Left<CacheFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signIn(any)).called(1);
        verify(
          mockSecureStorage.saveSecureData(
            key: CacheConstants.token,
            value: tToken,
          ),
        ).called(1);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [CacheFailure] when local storage fails after secure storage succeeds',
      () async {
        // Arrange
        setUpMockSignInSuccess();
        when(
          mockSecureStorage.saveSecureData(
            key: anyNamed('key'),
            value: anyNamed('value'),
          ),
        ).thenAnswer((_) async {});
        when(
          mockLocalStorage.saveData(
            key: anyNamed('key'),
            value: anyNamed('value'),
          ),
        ).thenThrow(const CacheException('Failed to save user data locally'));

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<CacheFailure>());
            expect(failure.message, 'Failed to save user data locally');
          },
          (_) => fail('Expected Left<CacheFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signIn(any)).called(1);
        verify(
          mockSecureStorage.saveSecureData(
            key: CacheConstants.token,
            value: tToken,
          ),
        ).called(1);
        verify(
          mockLocalStorage.saveData(
            key: CacheConstants.cachedUser,
            value: tSerializedUser,
          ),
        ).called(1);
      },
    );

    test(
      'should return [UnknownFailure] when an unexpected exception occurs',
      () async {
        // Arrange
        when(
          mockAuthApiService.signIn(any),
        ).thenThrow(Exception('Unexpected error occurred'));

        // Act
        final result = await authRepoImpl.signIn(tSignInParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<UnknownFailure>());
            expect(failure.message, 'Unexpected error occurred');
          },
          (_) => fail('Expected Left<UnknownFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signIn(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );
  });

  group('AuthRepoImpl - signUp', () {
    test(
      'should return [UserEntity] and cache token and user locally when remote signUp succeeds',
      () async {
        // Arrange
        setUpMockSignUpSuccess();
        setUpMockStorageSuccess();

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        expect(result, Right(tUserEntity));

        verify(
          mockAuthApiService.signUp(
            argThat(
              isA<SignUpRequestBody>()
                  .having((r) => r.name, 'name', tName)
                  .having((r) => r.email, 'email', tEmail)
                  .having((r) => r.password, 'password', tPassword)
                  .having((r) => r.rePassword, 'rePassword', tRePassword)
                  .having((r) => r.phone, 'phone', tPhone),
            ),
          ),
        ).called(1);

        verify(
          mockSecureStorage.saveSecureData(
            key: CacheConstants.token,
            value: tToken,
          ),
        ).called(1);

        verify(
          mockLocalStorage.saveData(
            key: CacheConstants.cachedUser,
            value: tSerializedUser,
          ),
        ).called(1);

        verifyNoMoreInteractions(mockAuthApiService);
        verifyNoMoreInteractions(mockSecureStorage);
        verifyNoMoreInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [NetworkFailure] when network connection fails during signUp',
      () async {
        // Arrange
        when(mockAuthApiService.signUp(any)).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/signup'),
            type: DioExceptionType.connectionError,
          ),
        );

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<NetworkFailure>());
            expect(
              failure.message,
              'Connection error, please check your internet connection',
            );
          },
          (_) => fail('Expected Left<NetworkFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signUp(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [ServerFailure] with status code when server returns a bad response during signUp',
      () async {
        // Arrange
        when(mockAuthApiService.signUp(any)).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/signup'),
            response: Response(
              requestOptions: RequestOptions(path: '/signup'),
              statusCode: 409,
              data: {'message': 'Account Already Exists'},
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<ServerFailure>());
            expect(failure.message, 'Account Already Exists');
            expect(failure.statusCode, 409);
          },
          (_) => fail('Expected Left<ServerFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signUp(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [ServerFailure] and not cache data when token is null or empty in signUp response',
      () async {
        // Arrange
        final emptyTokenResponse = AuthResponseModel(
          message: 'Success',
          token: '',
          user: tUserModel,
        );
        setUpMockSignUpSuccess(emptyTokenResponse);

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<ServerFailure>());
            expect(
              failure.message,
              'Received empty or invalid token from server.',
            );
          },
          (_) => fail('Expected Left<ServerFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signUp(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [ServerFailure] and not cache data when user data is missing in signUp response',
      () async {
        // Arrange
        final missingUserResponse = AuthResponseModel(
          message: 'Success',
          token: tToken,
          user: null,
        );
        setUpMockSignUpSuccess(missingUserResponse);

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<ServerFailure>());
            expect(
              failure.message,
              'User data is missing from server response.',
            );
          },
          (_) => fail('Expected Left<ServerFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signUp(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [CacheFailure] and abort subsequent operations when secure storage fails during signUp',
      () async {
        // Arrange
        setUpMockSignUpSuccess();
        when(
          mockSecureStorage.saveSecureData(
            key: anyNamed('key'),
            value: anyNamed('value'),
          ),
        ).thenThrow(const CacheException('Failed to save securely'));

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<CacheFailure>());
            expect(failure.message, 'Failed to save securely');
          },
          (_) => fail('Expected Left<CacheFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signUp(any)).called(1);
        verify(
          mockSecureStorage.saveSecureData(
            key: CacheConstants.token,
            value: tToken,
          ),
        ).called(1);
        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [CacheFailure] when local storage fails during signUp after secure storage succeeds',
      () async {
        // Arrange
        setUpMockSignUpSuccess();
        when(
          mockSecureStorage.saveSecureData(
            key: anyNamed('key'),
            value: anyNamed('value'),
          ),
        ).thenAnswer((_) async {});
        when(
          mockLocalStorage.saveData(
            key: anyNamed('key'),
            value: anyNamed('value'),
          ),
        ).thenThrow(const CacheException('Failed to save user locally'));

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<CacheFailure>());
            expect(failure.message, 'Failed to save user locally');
          },
          (_) => fail('Expected Left<CacheFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signUp(any)).called(1);
        verify(
          mockSecureStorage.saveSecureData(
            key: CacheConstants.token,
            value: tToken,
          ),
        ).called(1);
        verify(
          mockLocalStorage.saveData(
            key: CacheConstants.cachedUser,
            value: tSerializedUser,
          ),
        ).called(1);
      },
    );

    test(
      'should return [UnknownFailure] when an unexpected exception occurs during signUp',
      () async {
        // Arrange
        when(
          mockAuthApiService.signUp(any),
        ).thenThrow(Exception('Unexpected error occurred'));

        // Act
        final result = await authRepoImpl.signUp(tSignUpParams);

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<UnknownFailure>());
            expect(failure.message, 'Unexpected error occurred');
          },
          (_) => fail('Expected Left<UnknownFailure, UserEntity> but got Right'),
        );

        verify(mockAuthApiService.signUp(any)).called(1);
        verifyZeroInteractions(mockSecureStorage);
        verifyZeroInteractions(mockLocalStorage);
      },
    );
  });

  group('AuthRepoImpl - signOut', () {
    test(
      'should clear secure storage and local storage successfully and return [Unit] when signOut succeeds',
      () async {
        // Arrange
        when(
          mockSecureStorage.removeSecureData(key: anyNamed('key')),
        ).thenAnswer((_) async {});

        when(
          mockLocalStorage.removeData(key: anyNamed('key')),
        ).thenAnswer((_) async => true);

        // Act
        final result = await authRepoImpl.signOut();

        // Assert
        expect(result, const Right(unit));

        verify(
          mockSecureStorage.removeSecureData(key: CacheConstants.token),
        ).called(1);

        verify(
          mockLocalStorage.removeData(key: CacheConstants.cachedUser),
        ).called(1);

        verifyNoMoreInteractions(mockSecureStorage);
        verifyNoMoreInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [CacheFailure] and abort local storage deletion when secure storage removal fails',
      () async {
        // Arrange
        when(
          mockSecureStorage.removeSecureData(key: anyNamed('key')),
        ).thenThrow(const CacheException('Failed to delete secure data'));

        // Act
        final result = await authRepoImpl.signOut();

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<CacheFailure>());
            expect(failure.message, 'Failed to delete secure data');
          },
          (_) => fail('Expected Left<CacheFailure, Unit> but got Right'),
        );

        verify(
          mockSecureStorage.removeSecureData(key: CacheConstants.token),
        ).called(1);

        verifyZeroInteractions(mockLocalStorage);
      },
    );

    test(
      'should return [CacheFailure] when local storage removal fails after secure storage succeeds',
      () async {
        // Arrange
        when(
          mockSecureStorage.removeSecureData(key: anyNamed('key')),
        ).thenAnswer((_) async {});

        when(
          mockLocalStorage.removeData(key: anyNamed('key')),
        ).thenThrow(const CacheException('Failed to delete local data'));

        // Act
        final result = await authRepoImpl.signOut();

        // Assert
        result.fold(
          (failure) {
            expect(failure, isA<CacheFailure>());
            expect(failure.message, 'Failed to delete local data');
          },
          (_) => fail('Expected Left<CacheFailure, Unit> but got Right'),
        );

        verify(
          mockSecureStorage.removeSecureData(key: CacheConstants.token),
        ).called(1);

        verify(
          mockLocalStorage.removeData(key: CacheConstants.cachedUser),
        ).called(1);

        verifyNoMoreInteractions(mockSecureStorage);
        verifyNoMoreInteractions(mockLocalStorage);
      },
    );
  });
}
