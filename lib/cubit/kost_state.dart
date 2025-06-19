part of 'kost_cubit.dart';

abstract class KostState extends Equatable {
  @override
  List<Object> get props => [];
}

class KostInitial extends KostState {}

class KostLoading extends KostState {}

class KostLoaded extends KostState {
  final List<Kost> kosts;

  KostLoaded(this.kosts);

  @override
  List<Object> get props => [kosts];
}

class KostError extends KostState {
  final String message;

  KostError(this.message);

  @override
  List<Object> get props => [message];
}
