import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:image_picker/image_picker.dart';

class ChatRepository {
  final _network = NetworkApiService();

  Future<dynamic> sendMessage(var data, XFile media, String token) async {
    dynamic response = await _network.postMultiPartWithHeaderAndFiles(
      AppUrl.sendMessage,
      data,
      media,
      token,
    );
    return response;
  }

  Future<dynamic> votePoll(var data, String token) async {
    dynamic response = await _network.postApiWithHeaders(
      AppUrl.votePoll,
      data,
      token,
    );
    return response;
  }

  Future<dynamic> updatePollResult(var data, String token) async {
    dynamic response = await _network.postApiWithHeaders(
      AppUrl.endPoll,
      data,
      token,
    );
    return response;
  }

  Future<dynamic> getPollDetails(var data, String token) async {
    dynamic response = await _network.postApiWithHeaders(
      AppUrl.getPollDetails,
      data,
      token,
    );
    return response;
  }

  Future<dynamic> getAllMessageBySessionId(
      String sessionID, String token, int page, int pageSize) async {
    dynamic response = await _network.getApiWithHeaders(
      '${AppUrl.getMessagesBySessionId}$sessionID&page=$page&limit=$pageSize',
      token,
    );
    return response;
  }
}
