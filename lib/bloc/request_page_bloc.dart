// ignore_for_file: camel_case_types

import 'package:api_client/data/model/request_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

///
/// EVENT
///

abstract class RequestPageBlocEvent {}

class RequestPageBlocEvent_set_request extends RequestPageBlocEvent {
  final RequestModel requestModel;
  RequestPageBlocEvent_set_request({required this.requestModel});
}

///
/// STATE
///

abstract class RequestPageBlocState {}

class RequestPageBlocState_initial extends RequestPageBlocState {}

class RequestPageBlocState_loading extends RequestPageBlocState {}

class RequestPageBlocState_loaded extends RequestPageBlocState {
  final RequestModel currentRequestModel;

  RequestPageBlocState_loaded({required this.currentRequestModel});
}

class RequestPageBlocState_error extends RequestPageBlocState {}

///
/// BLOC
///

class RequestPageBloc extends Bloc<RequestPageBlocEvent, RequestPageBlocState> {
  RequestPageBloc() : super(RequestPageBlocState_initial()) {
    ///
    /// SET REQUEST
    ///
    on<RequestPageBlocEvent_set_request>((event, emit) {
      emit(
        RequestPageBlocState_loaded(currentRequestModel: event.requestModel),
      );
    });


    ///
  }
}
