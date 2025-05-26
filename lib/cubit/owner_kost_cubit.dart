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
    } catch (e) {
      emit(OwnerKostFailed(e.toString()));
    }
  }
}
