import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class NotificationRepository {
  final network = NetworkApiService();

  Future<dynamic> getNotication(String token) async {
    dynamic response =
        await network.getApiWithHeaders(AppUrl.notification, token);
    return response;
  }
}
