import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class ReviewRepository {
  final _network = NetworkApiService();

  Future<dynamic> getReviews(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.getReviews, data, token);
    return response;
  }

  Future<dynamic> makeFavoriteService(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.makeFavoriteService, data, token);
    return response;
  }
}
