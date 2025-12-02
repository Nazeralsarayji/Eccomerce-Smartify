import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/cubit/auth_state.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/services/saller_services.dart';
import 'package:smartify/services/user_services.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  void selectSignIn() => emit(AuthSignInState());

  void selectSignUp() => emit(AuthSignUpState());

  Future<void> registerUser({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String address,
    required String phone,
  }) async {
    emit(AuthLoadingState());

    ApiResponse response = await register(
      firstName,
      lastName,
      email,
      password,
      address,
      phone,
    );

    if (response.error == null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthErrorState(response.error!));
    }
  }

  Future<void> registerSaller({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    emit(AuthLoadingState());

    try {
      ApiResponse response =
          await registerSallers(name, email, password, phone);
      if (response.data != null) {
        print('✅ Registration successful: ${response.data}');
        emit(AuthSuccessState());
      } else {
        print('❌ Registration failed: ${response.error}');
        emit(AuthErrorState(response.error ?? 'Unknown error'));
      }
    } catch (e) {
      print('❌ Exception occurred: $e');
      emit(AuthErrorState('An error occurred: $e'));
    }
  }

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      emit(AuthErrorState('Please fill all fields.'));
      return;
    }

    emit(AuthLoadingState());
    ApiResponse response = await logIn(email, password);
    if (response.error == null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthErrorState(response.error!));
    }
  }

  Future<void> loginSaller({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      emit(AuthErrorState('Please fill all fields.'));
      return;
    }

    emit(AuthLoadingState());
    ApiResponse response = await logInSaller(email, password);
    if (response.error == null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthErrorState(response.error!));
    }
  }
}
