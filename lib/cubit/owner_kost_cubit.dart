import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rbac_flutter/models/owner_kost_model.dart';
import 'package:rbac_flutter/services/owner_kost_service.dart';

part 'owner_kost_state.dart';

class OwnerKostCubit extends Cubit<OwnerKostState> {
  OwnerKostCubit() : super(OwnerKostInitial());

  void register({
    required String fullname,
    required String noTelp,
    required String nik,
    required String alamat,
    required String userId,
  }) async {
    try {
      emit(OwnerKostLoading());

      OwnerKostModel ownerKost = await OwnerKostService().register(
        fullname: fullname,
        noTelp: noTelp,
        nik: nik,
        alamat: alamat,
        userId: userId,
      );
      emit(OwnerKostSuccess(ownerKost));
      emit(OwnerKostLoaded(ownerKost));
    } catch (e) {
      emit(OwnerKostFailed(e.toString()));
    }
  }

  Future<void> fetchOwnerKost(String userId) async {
    emit(OwnerKostLoading());
    try {
      final OwnerKostModel? kostOwner = await OwnerKostService()
          .fetchOwnerKostByUserId(userId);
      emit(OwnerKostLoaded(kostOwner));
    } catch (e) {
      emit(OwnerKostFailed(e.toString()));
      emit(const OwnerKostLoaded(null));
    }
  }

  Future<void> updateOwnerKost({
    required String userId,
    required String fullname,
    required String noTelp,
    required String nik,
    required String alamat,
  }) async {
    emit(OwnerKostLoading());
    try {
      final OwnerKostModel updatedKostOwner = await OwnerKostService().update(
        fullname: fullname,
        noTelp: noTelp,
        nik: nik,
        alamat: alamat,
        userId: userId,
      );
      emit(OwnerKostSuccess(updatedKostOwner));
      emit(OwnerKostLoaded(updatedKostOwner));
    } catch (e) {
      emit(OwnerKostFailed(e.toString()));
    }
  }

  Future<void> deleteOwnerKost(String userId) async {
    emit(OwnerKostLoading());
    try {
      await OwnerKostService().delete(userId);
      emit(OwnerKostSuccess(null));
      emit(const OwnerKostLoaded(null));
    } catch (e) {
      emit(OwnerKostFailed(e.toString()));
    }
  }
}
