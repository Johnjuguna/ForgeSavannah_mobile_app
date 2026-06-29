abstract final class AppRoutes {
  static const String authGate       = '/';
  static const String login          = '/login';
  static const String signup         = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verify';
  static const String home           = '/home';
  static const String patients       = '/patients';
  static const String patientNew     = '/patients/new';
  static const String patientDetail  = '/patients/:id';
  static const String reconcile      = '/patients/:id/reconcile';
  static const String visits         = '/patients/:id/visits';
  static const String visitNew       = '/patients/:id/visits/new';
  static const String allergies      = '/patients/:id/allergies';
  static const String chronic        = '/patients/:id/chronic';
  static const String consent        = '/patients/:id/consent';
  static const String reports        = '/reports';
  static const String facility       = '/facility';
  static const String settings       = '/settings';

  static String patientDetailPath(String id) => '/patients/$id';
  static String reconcilePath(String id)     => '/patients/$id/reconcile';
  static String visitsPath(String id)        => '/patients/$id/visits';
  static String visitNewPath(String id)      => '/patients/$id/visits/new';
  static String allergiesPath(String id)     => '/patients/$id/allergies';
  static String chronicPath(String id)       => '/patients/$id/chronic';
  static String consentPath(String id)       => '/patients/$id/consent';
  static String otpPath(String email)        => '/otp-verify?email=$email';
}
