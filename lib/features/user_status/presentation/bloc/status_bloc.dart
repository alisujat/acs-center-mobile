import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/domain/usecases/add_status.dart';
import 'package:blog_app/features/user_status/domain/usecases/delete_status.dart';
import 'package:blog_app/features/user_status/domain/usecases/fetch_status.dart';
import 'package:blog_app/features/user_status/domain/usecases/fetch_status_by_id.dart';
import 'package:blog_app/features/user_status/domain/usecases/update_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'status_event.dart';
part 'status_state.dart';

class StatusBloc extends Bloc<StatusEvent, StatusState> {
  final AddStatus _addStatusEvent;
  final FetchAllStatus _fetchStatusList;
  final FetchStatusByIdUserCase _fetchStatusById;
  final DeleteStatusUseCase _deleteStatusUseCase;
  final UpdateStatusUserCase _updateStatusUserCase;
  StatusBloc(
      {required AddStatus addStatusEvent,
      required FetchAllStatus fetchStatusList,
      required FetchStatusByIdUserCase fetchStatusById,
      required DeleteStatusUseCase deleteStatusUseCase,
      required UpdateStatusUserCase updateStatusUserCase})
      : _addStatusEvent = addStatusEvent,
        _fetchStatusList = fetchStatusList,
        _fetchStatusById = fetchStatusById,
        _deleteStatusUseCase = deleteStatusUseCase,
        _updateStatusUserCase = updateStatusUserCase,
        super(UserStatusInitial()) {
    on<AddStatusEvent>((event, emit) async {
      emit(UserStatusLoading());
      try {
        final response = await _addStatusEvent(UserUploadModel(
            statusId: event.userUploadModel.statusId,
            userId: event.userUploadModel.userId,
            fileUrl: event.userUploadModel.fileUrl,
            caption: event.userUploadModel.caption,
            createdAt: event.userUploadModel.createdAt,
            userName: event.userUploadModel.userName));
        return response.fold((l) => emit(UserStatusFailure(l.message)),
            (r) => emit(UserStatusSuccessMessage(r)));
      } catch (e) {
        emit(UserStatusFailure(e.toString()));
      }
    });

    on<FetchStatusList>((event, emit) async {
      emit(UserStatusLoading());
      try {
        final res = await _fetchStatusList(null);
        return res.fold(
            (l) => emit(UserStatusFailure('Error in fetching status')),
            (r) => emit(UserStatusSuccessUserDataList(r)));
      } catch (e) {
        print('error in fetch user::::::::$e');
        emit(UserStatusFailure(e.toString()));
      }
    });

    on<FetchStatusById>((event, emit) async {
      emit(UserStatusLoading());

      try {
        final res = await _fetchStatusById(event.statusId);
        return res.fold(
            (l) => emit(UserStatusFailure('Error in fetching status')),
            (r) => emit(UserStatusSuccessData(r)));
      } catch (e) {
        emit(UserStatusFailure(e.toString()));
      }
    });

    on<DeleteStatus>((event, emit) async {
      emit(UserStatusLoading());

      try {
        final res = await _deleteStatusUseCase(event.statusId);
        return res.fold(
            (l) => emit(UserStatusFailure('Error in deleting status')),
            (r) => emit(UserStatusSuccessMessage('Successfully Deleted')));
      } catch (e) {
        emit(UserStatusFailure(e.toString()));
      }
    });

    on<UpdateStatus>((event, emit) async {
      emit(UserStatusLoading());
      try {
        final res = await _updateStatusUserCase(event.status);
        return res.fold(
            (l) => emit(UserStatusFailure('Error in updating status')),
            (r) => emit(UserStatusSuccessData(
                UserUploadModel(userId: SharedPrefs.getUserId() ?? ''))));
      } catch (e) {
        emit(UserStatusFailure(e.toString()));
      }
    });
  }
}
