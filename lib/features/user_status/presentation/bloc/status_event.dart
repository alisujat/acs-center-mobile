part of 'status_bloc.dart';

@immutable
sealed class StatusEvent {}

final class AddStatusEvent extends StatusEvent {
  final UserUploadModel userUploadModel;
  AddStatusEvent({required this.userUploadModel});
}

final class FetchStatusList extends StatusEvent {
  FetchStatusList();
}

final class FetchStatusById extends StatusEvent {
  final String statusId;
  FetchStatusById({required this.statusId});
}


final class DeleteStatus extends StatusEvent {
  final String statusId;
  DeleteStatus({required this.statusId});
}


final class UpdateStatus extends StatusEvent {
  final UserUploadModel status;
  UpdateStatus({required this.status});
}
