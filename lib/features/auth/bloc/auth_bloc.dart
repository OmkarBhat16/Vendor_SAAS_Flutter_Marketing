import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:marketing_agent_flutter/core/services/secure_storage_service.dart';
import 'package:marketing_agent_flutter/features/auth/auth_service.dart';
import 'package:marketing_agent_flutter/models/login_model.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthCheckLoginStatusEvent>(authCheckLoginStatusEvent());
    on<AuthLoginButtonClickedEvent>(authLoginButtonClickedEvent());
  }

  final authService = AuthService();
  final ssService = SecureStorageService();

  EventHandler<AuthLoginButtonClickedEvent, AuthState>
  authLoginButtonClickedEvent() {
    return (event, emit) async {
      emit(AuthLoadingState());
      try {
        final LoginModel response = await authService.login(
          username: event.username,
          password: event.password,
        );

        if (response.token.isNotEmpty) {
          await ssService.setToken(response.token);
        } else {
          throw "Login failed, token is empty.";
        }

        emit(AuthLoggedInState());
      } catch (error) {
        debugPrint("Error in Login: $error");
        emit(AuthErrorState(error.toString()));
      }
    };
  }

  EventHandler<AuthCheckLoginStatusEvent, AuthState>
  authCheckLoginStatusEvent() {
    return (event, emit) async {
      emit(AuthLoadingState());
      try {
        final token = await ssService.getToken();
        if (token != null && token.isNotEmpty) {
          emit(AuthLoggedInState());
        } else {
          emit(AuthLoggedOutState());
        }
      } catch (error) {
        emit(AuthErrorState(error.toString()));
      }
    };
  }
}
