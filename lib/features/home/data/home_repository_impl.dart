/// lib/features/home/data/home_repository_impl.dart
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failure.dart';
import '../domain/dashboard_entity.dart';
import '../domain/i_home_repository.dart';
import 'home_remote_datasource.dart';

@LazySingleton(as: IHomeRepository)
class HomeRepositoryImpl implements IHomeRepository {
  HomeRepositoryImpl(this._remote);

  final HomeRemoteDatasource _remote;

  @override
  Future<Either<Failure, DashboardEntity>> getDashboard() async {
    try {
      final dto = await _remote.getDashboard();
      return Right(
        DashboardEntity(
          userId: dto.userId,
          fullName: dto.fullName,
          roles: dto.roles,
          facility: dto.facility,
          facilityName: dto.facilityName,
          pendingAlerts: dto.pendingAlerts,
          visitsToday: dto.visitsToday,
        ),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        return const Left(NetworkFailure());
      }
      if (e.response?.statusCode == 401 || e.response?.statusCode == 403) {
        return const Left(SessionNotFoundFailure());
      }
      return Left(ServerFailure(e.message ?? 'server_error'));
    }
  }
}
