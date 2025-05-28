import '../../configs/configs.dart';

class ApiEndPoints {

  static String accessServer() {
    return '${Configs.baseUrl}${Configs.server}';
  }

  static String getAppId() {
    return '${Configs.getAppId}';
  }

}