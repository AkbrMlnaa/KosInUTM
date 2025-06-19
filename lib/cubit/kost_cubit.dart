import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rbac_flutter/models/kost_model.dart';
import 'package:rbac_flutter/services/kost_service.dart';

part 'kost_state.dart';

class KostCubit extends Cubit<KostState> {
  final KostService kostService = KostService();

  KostCubit() : super(KostInitial());

  Future<void> fetchKosts() async {
    emit(KostLoading());
    try {
      List<Kost> kosts = await kostService.fetchKosts();
      emit(KostLoaded(kosts));
    } catch (e) {
      emit(KostError(e.toString()));
    }
  }
}
