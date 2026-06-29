/// lib/features/home/presentation/cubit/home_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/dashboard_entity.dart';
import '../../domain/i_home_repository.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeInitial());

  final IHomeRepository _repository;

  Future<void> loadDashboard() async {
    emit(const HomeLoading());
    final result = await _repository.getDashboard();
    result.fold(
      (failure) => emit(HomeError(failure)),
      (dashboard) => emit(HomeLoaded(dashboard)),
    );
  }
}
