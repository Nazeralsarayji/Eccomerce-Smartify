import 'package:equatable/equatable.dart';

abstract class StoreState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StoreInitialState extends StoreState {}

class StoreLoadingState extends StoreState {}

class StoreSuccessState extends StoreState {}

class StoreErrorState extends StoreState {
  final String error;
  StoreErrorState(this.error);

  @override
  List<Object?> get props => [error];
}
