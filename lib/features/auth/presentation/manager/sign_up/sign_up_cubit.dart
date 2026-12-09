import 'package:e_commerce/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:e_commerce/features/user/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase _signUpUseCase;

  SignUpCubit(this._signUpUseCase) : super(const SignUpInitial());

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    emit(const SignUpLoading());

    final result = await _signUpUseCase(
      SignUpParams(
        name: name,
        email: email,
        password: password,
        rePassword: rePassword,
        phone: phone,
      ),
    );

    result.fold(
      (failure) => emit(SignUpFailure(errorMessage: failure.message)),
      (user) => emit(SignUpSuccess(user: user)),
    );
  }
}
