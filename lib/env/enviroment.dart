
import 'package:bakulfresh/env/prod_config.dart';
import 'package:bakulfresh/env/staging_config.dart';

import 'base_env_config.dart';
import 'local_config.dart';

class Environment {
  factory Environment() {
    return _singleton;
  }

  Environment._internal();

  static final Environment _singleton = Environment._internal();

  static const String local = 'LOCAL';
  static const String staging = 'STAGING';
  static const String prod = 'PROD';

  late BaseEnvConfig config;

  initConfig(String environment) {
    config = _getConfig(environment);
  }

  BaseEnvConfig _getConfig(String environment) {
    switch (environment) {
      case Environment.prod:
        return ProdConfig();
      case Environment.local:
        return LocalConfig();
      case Environment.staging:
      default:
        return StagingConfig();
    }
  }
}
