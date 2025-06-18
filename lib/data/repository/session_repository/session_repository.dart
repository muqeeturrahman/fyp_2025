import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class SessionRepository {
  final _network = NetworkApiService();

  Future<dynamic> createSession(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.createSeassion, data, token);
    return response;
  }

  Future<dynamic> joinSession(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.joinSeassion, data, token);
    return response;
  }

  Future<dynamic> leaveSession(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.leaveSession, data, token);
    return response;
  }

  Future<dynamic> startSession(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.startsession, data, token);
    return response;
  }

  Future<dynamic> getMySessionsRecommendationsBySessionId(
      String sessionId, String token) async {
    dynamic response = await _network.getApiWithHeaders(
        AppUrl.getMySessionsRecommendationsBySessionId + sessionId, token);
    return response;
  }

  Future<dynamic> removeUserFromSession(var data, String token) async {
    dynamic response = await _network.postApiWithHeaders(
        AppUrl.removeUserFromSession, data, token);
    return response;
  }

  Future<dynamic> endSession(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.endSession, data, token);
    return response;
  }

  Future<dynamic> getMySessions(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.getMySessions, token);
    return response;
  }

  Future<dynamic> getMyJoinedSessions(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.getMyJoinedSessions, token);
    return response;
  }

  Future<dynamic> getMySessionsById(String token, dynamic data) async {
    dynamic response = await _network.postApiWithHeaders(
        AppUrl.getMySessionsDetailsById, data, token);
    return response;
  }
}
