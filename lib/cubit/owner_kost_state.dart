part of 'owner_kost_cubit.dart';

sealed class OwnerKostState extends Equatable {
  const OwnerKostState();

  @override
  List<Object?> get props => [];
}

final class OwnerKostInitial extends OwnerKostState {}

class OwnerKostLoading extends OwnerKostState {}

class OwnerKostLoaded extends OwnerKostState {
  final OwnerKostModel? kostOwner;

  const OwnerKostLoaded(this.kostOwner);

  @override
  List<Object?> get props => [kostOwner];
}

class OwnerKostSuccess extends OwnerKostState {
  final OwnerKostModel? ownerKost;

  OwnerKostSuccess(this.ownerKost);

  @override
  List<Object?> get props => [ownerKost];
}

class OwnerKostFailed extends OwnerKostState {
  final String error;

  OwnerKostFailed(this.error);

  @override
  List<Object> get props => [error];
}
