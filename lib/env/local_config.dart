

import '../enums/base_url_enum.dart';
import 'base_env_config.dart';
import 'enviroment.dart';

class LocalConfig extends BaseEnvConfig{
  @override
  String get baseUrl => BaseUrlEnum.staging.getBaseUrl();

  @override
  String get environmentName => Environment.local;

  @override
  String get mixPanelAppId => "";

  @override
  String get sendBirdAppId => "";
}