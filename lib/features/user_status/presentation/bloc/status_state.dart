part of 'status_bloc.dart';

@immutable
sealed class StatusState {}

final class UserStatusInitial extends StatusState {}

final class UserStatusLoading extends StatusState {}

final class UserStatusFailure extends StatusState {
  final String message;
  UserStatusFailure(this.message);
}

// Base success state
sealed class UserStatusSuccess extends StatusState {}

// Case 1: String response
final class UserStatusSuccessMessage extends UserStatusSuccess {
  final String message;
  UserStatusSuccessMessage(this.message);
}

// Case 2: UserStatus model response
final class UserStatusSuccessData extends UserStatusSuccess {
  final UserUploadModel data;
  UserStatusSuccessData(this.data);
}

// Case 2: UserStatus model response
final class UserStatusUpdatesMessage extends UserStatusSuccess {
  final String message;
  UserStatusUpdatesMessage(this.message);
}

// Case 3: List<UserStatus> response
final class UserStatusSuccessUserDataList extends UserStatusSuccess {
  final List<UserUploadModel> dataList;
  UserStatusSuccessUserDataList(this.dataList);
}
