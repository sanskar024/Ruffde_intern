part of 'my_orders_cubit.dart';

@immutable
abstract class MyOrdersState {}

class MyOrdersInitial extends MyOrdersState {}

class MyOrdersUpdated extends MyOrdersState {}

class MyOrdersLoading extends MyOrdersState {}

class MyOrdersSuccess extends MyOrdersState {}

class MyOrdersStateAccepted extends MyOrdersState {}

class MyOrdersStateDecline extends MyOrdersState {}

class MyOrdersFailure extends MyOrdersState {
  final String err;

  MyOrdersFailure({required this.err});
}

class MyOrdersIsLoading extends MyOrdersState {}

class MyOrdersStopLoading extends MyOrdersState {}
