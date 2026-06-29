/// lib/features/home/presentation/cubit/home_state.dart
part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded(this.dashboard);
  final DashboardEntity dashboard;

  @override
  List<Object?> get props => [dashboard];
}

class HomeError extends HomeState {
  const HomeError(this.failure);
  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
