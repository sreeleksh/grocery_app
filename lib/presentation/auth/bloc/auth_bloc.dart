import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usescases/check_login_status.dart';
import '../../../domain/usescases/login_usecase.dart';
import '../../../domain/usescases/signup.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Signup signup;
  final Login login;
  final CheckLoginStatus checkLoginStatus;

  AuthBloc({
    required this.signup,
    required this.login,
    required this.checkLoginStatus,
  }) : super(const AuthState()) {
    on<CheckAuthStatus>(_onCheckAuthStatus);
    on<LoginSubmitted>(_onLoginSubmitted);
    on<SignupSubmitted>(_onSignupSubmitted);
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        status: AuthStatus.loading,
      ),
    );

    try {
      final loggedIn = await checkLoginStatus();

      if (loggedIn) {
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: AuthStatus.unauthenticated,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
        ),
      );
    }
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        status: AuthStatus.loading,
        message: null,
      ),
    );

    try {
      final result = await login(
        email: event.email,
        password: event.password,
      );

      if (result) {
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            message: 'Login successful',
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: AuthStatus.failure,
            message: 'Invalid email or password',
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: 'Something went wrong',
        ),
      );
    }
  }

  Future<void> _onSignupSubmitted(
    SignupSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        status: AuthStatus.loading,
        message: null,
      ),
    );

    try {
      await signup(
        email: event.email,
        password: event.password,
      );

      emit(
        state.copyWith(
          status: AuthStatus.signupSuccess,
          message: 'Account created successfully',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: 'Unable to create account',
        ),
      );
    }
  }
}
