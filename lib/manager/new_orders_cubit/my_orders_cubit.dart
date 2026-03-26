import 'package:dinexo/socket_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'my_orders_state.dart';

class MyOrdersCubit extends Cubit<MyOrdersState> {
  MyOrdersCubit() : super(MyOrdersInitial());
  bool isLoading = false;
  void startLoading() {
    emit(MyOrdersIsLoading());
  }

  void stopLoading() {
    emit(MyOrdersStopLoading());
  }

  void updateState() {
    emit(MyOrdersUpdated());
  }

  Future<void> acceptOrder(SocketService socket, String id) async {
    try {
      emit(MyOrdersLoading());
      await socket.acceptOrder(id);
      emit(MyOrdersStateAccepted());
      emit(MyOrdersSuccess());
    } catch (e) {
      emit(MyOrdersFailure(err: e.toString()));
    }
  }

  Future<void> DeclineOrder(SocketService socket, String id) async {
    try {
      emit(MyOrdersLoading());
      await socket.DeclineOrder(id);
      emit(MyOrdersStateDecline());
      emit(MyOrdersSuccess());
    } catch (e) {
      emit(MyOrdersFailure(err: e.toString()));
    }
  }

  Future<void> Changestatus(SocketService socket, String id) async {
    try {
      emit(MyOrdersLoading());
      await socket.Changestatus(id);
      emit(MyOrdersSuccess());
    } catch (e) {
      emit(MyOrdersFailure(err: e.toString()));
    }
  }
}
