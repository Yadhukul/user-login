import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:userprofile/core/Stroage.dart';
import 'package:userprofile/data/model/UserModel.dart';
import 'package:userprofile/data/service/Auth.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> login(String username, String password) async {
    emit(LoginLoading());

    final authService = AuthService();

    try {
      final user = await authService.login(username, password);

      // Save tokens and user info
      await StorageService.saveAccessToken(user.accessToken);
      await StorageService.saveRefreshToken(user.refreshToken);
      await StorageService.saveUserInfo(user.toJson());

      emit(LoginSuccess(user));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
