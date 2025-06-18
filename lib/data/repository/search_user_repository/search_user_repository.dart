import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class SearchUserRepository {
  final _network = NetworkApiService();

  Future<dynamic> getUserByName(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.searchUserByName, data, token);
    return response;
  }
  Future<dynamic> inviteParticipant(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.sendSessionsInvitaion, data, token);
    return response;
  }
}
