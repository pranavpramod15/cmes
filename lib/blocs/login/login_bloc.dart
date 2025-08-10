// login_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    try {
      // Simulate login delay (e.g., API call)
      await Future.delayed(const Duration(seconds: 2));

      // Here you can add real login logic or validation.
      // For example, validate phone number format or call API.

      // For demo, treat all phone numbers as success
      emit(LoginSuccess(event.phoneNumber));
    } catch (e) {
      emit(LoginFailure('Login failed: ${e.toString()}'));
    }
  }
}
