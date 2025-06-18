import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class EventRepository {
  final _network = NetworkApiService();

  Future<dynamic> createEvent(var data, file, String token) async {
    dynamic response = await _network.postMutiPartWithMultipleMedia(
        AppUrl.createMyEvents, data, file, token);
    return response;
  }

  Future<dynamic> getMyEvent(String token, String param) async {
    dynamic response = await _network.getApiWithHeadersAndParam(
        AppUrl.getMyEvents, param, token);
    return response;
  }

  Future<dynamic> deleteMyEvent(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.deleteMyEvents, data, token);
    return response;
  }

  Future<dynamic> reportEvent(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.report, data, token);
    return response;
  }

  Future<dynamic> updateMyEvent(var data, file, String token) async {
    dynamic response = await _network.postMutiPartWithMultipleMedia(
        AppUrl.updateMyEvents, data, file, token);
    return response;
  }
}
