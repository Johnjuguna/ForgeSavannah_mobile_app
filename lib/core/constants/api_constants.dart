abstract final class ApiConstants {
  static const String apiResource = '/api/resource';
  static const String apiMethod   = '/api/method';

  static const String login           = '/api/method/login';
  static const String logout          = '/api/method/logout';
  static const String getLoggedUser   = '/api/method/frappe.auth.get_logged_user';

  static const String patients            = '$apiResource/Patient';
  static const String patientAliases      = '$apiResource/FS Patient Identity Alias';
  static const String patientVisits       = '$apiResource/FS Patient Visit';
  static const String visitSummaries      = '$apiResource/FS Patient Visit Summary';
  static const String patientAllergies    = '$apiResource/FS Patient Allergy';
  static const String alertFlags          = '$apiResource/Patient Alert Flag';
  static const String chronicConditions   = '$apiResource/FS Chronic Condition';
  static const String patientConsents     = '$apiResource/FS Patient Consent';
  static const String patientInsurance    = '$apiResource/FS Patient Insurance';
  static const String insuranceProviders  = '$apiResource/FS Insurance Provider';
  static const String healthFacilities    = '$apiResource/FS Health Facility';
  static const String nextOfKin           = '$apiResource/FS Next of Kin';
  static const String icd10Codes          = '$apiResource/ICD 10';
  static const String encounters          = '$apiResource/Patient Encounter';
  static const String inpatientRecords    = '$apiResource/Inpatient Record';
  static const String submitDoc           = '$apiMethod/frappe.client.submit';
  static const String cancelDoc           = '$apiMethod/frappe.client.cancel';
  static const String uploadFile          = '$apiMethod/upload_file';

  static const int defaultPageSize = 20;
  static const int reportPageSize  = 50;

  static const String fields          = 'fields';
  static const String filters         = 'filters';
  static const String limitStart      = 'limit_start';
  static const String limitPageLength = 'limit_page_length';
  static const String orderBy         = 'order_by';
}
