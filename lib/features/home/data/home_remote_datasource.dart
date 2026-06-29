/// lib/features/home/data/home_remote_datasource.dart
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract class HomeRemoteDatasource {
  Future<DashboardDto> getDashboard();
}

class DashboardDto {
  const DashboardDto({
    required this.userId,
    required this.fullName,
    required this.roles,
    this.facility,
    this.facilityName,
    this.pendingAlerts,
    this.visitsToday,
  });

  final String userId;
  final String fullName;
  final List<String> roles;
  final String? facility;
  final String? facilityName;
  final int? pendingAlerts;
  final int? visitsToday;

  factory DashboardDto.fromJson(Map<String, dynamic> json) {
    return DashboardDto(
      userId: json['user_id'] as String,
      fullName: json['full_name'] as String,
      roles: (json['roles'] as List<dynamic>).cast<String>(),
      facility: json['facility'] as String?,
      facilityName: json['facility_name'] as String?,
      pendingAlerts: json['pending_alerts'] as int?,
      visitsToday: json['visits_today'] as int?,
    );
  }
}

@LazySingleton(as: HomeRemoteDatasource)
class HomeRemoteDatasourceImpl implements HomeRemoteDatasource {
  HomeRemoteDatasourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<DashboardDto> getDashboard() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/method/forgesavannah.api.home.get_dashboard_data',
    );

    final body = response.data?['message'] as Map<String, dynamic>?;
    if (body == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'empty_dashboard_response',
      );
    }

    return DashboardDto.fromJson(body);
  }
}
