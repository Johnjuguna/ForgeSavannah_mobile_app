abstract final class AppStrings {
  static const String appName               = 'ForgeSavannah';
  static const String appTagline            = 'Kenya Healthcare Platform';

  // Auth screens
  static const String welcomeBack           = 'Welcome back';
  static const String signInToContinue      = 'Sign in to your account';
  static const String createAccount         = 'Create Account';
  static const String joinForgeSavannah     = 'Register your facility';
  static const String username              = 'Username or Email';
  static const String emailAddress          = 'Email Address';
  static const String password              = 'Password';
  static const String confirmPassword       = 'Confirm Password';
  static const String fullName              = 'Full Name';
  static const String facilityName          = 'Facility Name';
  static const String signIn                = 'Sign In';
  static const String signUp                = 'Create Account';
  static const String signOut               = 'Sign Out';
  static const String continueWithGoogle    = 'Continue with Google';
  static const String forgotPassword        = 'Forgot Password?';
  static const String resetPassword         = 'Reset Password';
  static const String sendResetLink         = 'Send Reset Code';
  static const String otpVerification       = 'Verify Your Email';
  static const String enterOtp              = 'Enter the 6-digit code sent to';
  static const String verifyOtp             = 'Verify Code';
  static const String resendCode            = 'Resend Code';
  static const String resendIn              = 'Resend in';
  static const String alreadyHaveAccount    = 'Already have an account?';
  static const String dontHaveAccount       = "Don't have an account?";
  static const String orContinueWith        = 'or continue with';
  static const String facilityNameHint      = 'e.g. Thika Level 4 Hospital';

  // Facility name explanation shown on signup
  static const String facilityNameExplain   =
      'This links your account to your healthcare facility.';

  // Validation
  static const String fieldRequired         = 'This field is required';
  static const String invalidEmail          = 'Enter a valid email address';
  static const String passwordTooShort      = 'Password must be at least 8 characters';
  static const String passwordsDoNotMatch   = 'Passwords do not match';
  static const String invalidOtp            = 'Incorrect code. Please try again.';
  static const String otpExpired            = 'Code expired. Request a new one.';

  // Auth errors shown to user
  static const String invalidCredentials    = 'Incorrect username or password';
  static const String accountNotFound       = 'No account found with this email';
  static const String accountDisabled       =
      'Your account has been disabled. Contact your facility administrator.';
  static const String sessionExpired        =
      'Your session has expired. Please sign in again.';
  static const String emailResetSent        =
      'Check your email for a verification code';
  static const String googleSignInFailed    =
      'Google Sign-In is not available yet. Please use your username and password.';

  // Navigation labels
  static const String home                  = 'Home';
  static const String patients              = 'Patients';
  static const String visits                = 'Visits';
  static const String clinical              = 'Clinical';
  static const String insurance             = 'Insurance';
  static const String facility              = 'Facility';
  static const String settings              = 'Settings';
  static const String reports               = 'Reports';

  // Patient
  static const String registerPatient       = 'Register Patient';
  static const String searchPatients        = 'Search patients...';
  static const String noPatients            = 'No patients found';

  // General errors
  static const String networkError          =
      'No internet connection. Your changes will sync when back online.';
  static const String serverError           = 'Server error. Please try again.';
  static const String unknownError          = 'Something went wrong. Please try again.';
  static const String syncPending           =
      'Changes saved locally and will sync when connection is restored.';

  // Clinical
  static const String allergyAlert          = 'ALLERGY ALERT';
  static const String noAllergies           = 'No allergy records on file';
  static const String consentRequired       =
      'Patient consent is required before proceeding';
  static const String shaIdVerified         = 'SHA ID verified';
  static const String shaIdNotFound         =
      'SHA profile not found. Patient may need manual registration with SHA.';
}
