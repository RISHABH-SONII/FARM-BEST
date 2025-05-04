

import '../enums/base_url_enum.dart';
import 'base_env_config.dart';
import 'enviroment.dart';

class ProdConfig extends BaseEnvConfig {
  @override
  String get baseUrl => BaseUrlEnum.admin.getBaseUrl();

  @override
  String get environmentName => Environment.prod;

  @override
  String get mixPanelAppId => "b98cddb0506ce694132db75d1898d87e";

  @override
  String get sendBirdAppId => "";
}
