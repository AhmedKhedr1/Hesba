import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/errors/failures.dart';
import 'package:hesba/features/Auth/domain/repos/auth_repo.dart';
import 'package:hesba/features/Auth/presentation/providers/auth_dependencies.dart';
import 'package:hesba/features/Auth/presentation/providers/delete_user/delete_user_state.dart';

final deleteUserProvider =
    NotifierProvider.autoDispose<DeleteUserNotifier, DeleteUserState>(
      DeleteUserNotifier.new,
    );

class DeleteUserNotifier extends Notifier<DeleteUserState> {
  late AuthRepo _authRepo;

  @override
  DeleteUserState build() {
    _authRepo = ref.read(authRepoProvider);
    return DeleteUserStateInitial();
  }

  Future<void> deleteUser() async {
    state = DeleteUserStateLoading();

    final result = await _authRepo.deleteUser();

    result.fold(
      (failure) {
        if (failure is RecentLoginRequiredFailure) {
          state = DeleteUserStateRequiresReauthentication();
        } else {
          state = DeleteUserStateFailure(errMessage: failure.message);
        }
      },
      (_) {
        state = DeleteUserStateSuccess();
      },
    );
  }

  Future<void> reauthenticateWithPassword({required String password}) async {
    state = DeleteUserStateLoading();

    final result = await _authRepo.reauthenticateWithPassword(
      password: password,
    );

    await result.fold(
      (failure) async {
        state = DeleteUserStateFailure(errMessage: failure.message);
      },
      (_) async {
        await deleteUser();
      },
    );
  }

  // Reauthenticate with Google
  Future<void> reauthenticateWithGoogle() async {
    state = DeleteUserStateLoading();

    final result = await _authRepo.reauthenticateWithGoogle();

    await result.fold(
      (failure) async {
        state = DeleteUserStateFailure(errMessage: failure.message);
      },
      (_) async {
        await deleteUser();
      },
    );
  }

  // Reset State
  void resetState() {
    state = DeleteUserStateInitial();
  }
}
