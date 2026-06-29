class AppConfig {
  final String baseUrl;
  final bool isProduction;

  const AppConfig._({
    required this.baseUrl,
    required this.isProduction,
  });

  /// Use this on emulator — 10.0.2.2 maps to your PC's localhost
  const AppConfig.development()
      : baseUrl = 'http://10.0.2.2:8000',
        isProduction = false;

  /// Use this for real device / production
  const AppConfig.production()
      : baseUrl = 'https://forgesavannah.com',
        isProduction = true;
}