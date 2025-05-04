

import '../enums/base_url_enum.dart';
import 'base_env_config.dart';
import 'enviroment.dart';

class StagingConfig extends BaseEnvConfig {
  @override
  String get baseUrl => BaseUrlEnum.staging.getBaseUrl();

  @override
  String get environmentName => Environment.staging;

  @override
  String get mixPanelAppId => "512b7d0533f55b5cd2daafcfbb078a07";

  @override
  String get sendBirdAppId => "";
}
