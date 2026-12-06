sealed class DeleteUserState {}

class DeleteUserStateInitial extends DeleteUserState {}

class DeleteUserStateLoading extends DeleteUserState {}

class DeleteUserStateFailure extends DeleteUserState {
  final String errMessage;

  DeleteUserStateFailure({
    required this.errMessage,
  });
}

class DeleteUserStateRequiresReauthentication extends DeleteUserState {}

class DeleteUserStateSuccess extends DeleteUserState {}