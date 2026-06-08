import 'package:flutter/foundation.dart';

enum AppEnvironment { dev, uat, demo, prod }

class EnvironmentService {
  EnvironmentService._();

  // Load environment from command line --dart-define=ENV=dev
  static const String _compileTimeEnv = String.fromEnvironment(
    'ENV',
    defaultValue: 'demo',
  );

  static AppEnvironment _getInitialEnvironment() {
    switch (_compileTimeEnv.toLowerCase()) {
      case 'dev':
        return AppEnvironment.dev;
      case 'uat':
        return AppEnvironment.uat;
      case 'prod':
      case 'production':
        return AppEnvironment.prod;
      case 'demo':
      default:
        return AppEnvironment.demo;
    }
  }

  // ValueNotifier to allow reactive changes in the UI
  static final ValueNotifier<AppEnvironment> currentEnvironment =
      ValueNotifier<AppEnvironment>(_getInitialEnvironment());

  static const Map<AppEnvironment, String> _baseUrls = {
    AppEnvironment.dev:
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/dev/',
    AppEnvironment.uat:
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/uat/',
    AppEnvironment.demo:
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/demo/',
    AppEnvironment.prod:
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/prod/',
  };

  static String get baseUrl => _baseUrls[currentEnvironment.value]!;

  static void setEnvironment(AppEnvironment env) {
    currentEnvironment.value = env;
  }
}
