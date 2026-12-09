import 'package:e_commerce/features/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_out_state.dart';

class SignOutCubit extends Cubit<SignOutState> {
  final SignOutUseCase _signOutUseCase;

  SignOutCubit(this._signOutUseCase) : super(const SignOutInitial());

  Future<void> signOut() async {
    emit(const SignOutLoading());

    final result = await _signOutUseCase();

    result.fold(
      (failure) => emit(SignOutFailure(failure.message)),
      (_) => emit(const SignOutSuccess()),
    );
  }
}
