import 'package:book_shoppy/features/auth/cubit/auth_state.dart';
import 'package:book_shoppy/features/auth/interfaces/auth_repository.dart';
import 'package:book_shoppy/features/auth/models/user/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthInitial());

  Future<void> login(String username, String password) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.login(username, password);
      emit(AuthSuccess(user: user));
    } catch (e) {
      emit(AuthError(errorMessage: e.toString()));
    }
  }

  void logout() {
    _authRepository.logout();
    emit(AuthInitial());
  }

  bool isLoggedIn() {
    return _authRepository.isLoggedIn();
  }

  User? get currentUser {
    final state = this.state;

    if (state is AuthSuccess) {
      return state.user;
    }

    return null;
  }
}
