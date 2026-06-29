/// lib/features/home/domain/i_home_repository.dart
import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';
import 'dashboard_entity.dart';

abstract class IHomeRepository {
  Future<Either<Failure, DashboardEntity>> getDashboard();
}
