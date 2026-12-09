import 'package:e_commerce/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:e_commerce/features/user/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  final SignInUseCase _signInUseCase;

  SignInCubit(this._signInUseCase) : super(const SignInInitial());

  Future<void> signIn({required String email, required String password}) async {
    emit(const SignInLoading());

    final result = await _signInUseCase(
      SignInParams(email: email, password: password),
    );

    result.fold(
      (failure) => emit(SignInFailure(errorMessage: failure.message)),
      (user) => emit(SignInSuccess(user: user)),
    );
  }
}
