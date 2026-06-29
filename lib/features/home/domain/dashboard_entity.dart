/// lib/features/home/domain/dashboard_entity.dart
class DashboardEntity {
  const DashboardEntity({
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

  bool get hasFacility => facility != null && facility!.isNotEmpty;

  AppRole get primaryRole {
    const priority = [
      AppRole.facilityAdmin,
      AppRole.physician,
      AppRole.nurse,
      AppRole.receptionist,
      AppRole.patient,
    ];
    for (final role in priority) {
      if (roles.contains(role.frappeRoleName)) return role;
    }
    return AppRole.unknown;
  }
}

enum AppRole {
  facilityAdmin('Healthcare Administrator'),
  physician('Physician'),
  nurse('Nursing User'),
  receptionist('Receptionist'),
  patient('Patient'),
  unknown('');

  const AppRole(this.frappeRoleName);
  final String frappeRoleName;
}
