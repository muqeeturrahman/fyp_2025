import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class ServiceRepository {
  final _network = NetworkApiService();

  Future<dynamic> createService(var data, file, String token) async {
    dynamic response = await _network.postMutiPartWithMultipleMedia(
        AppUrl.createService, data, file, token);
    return response;
  }

  Future<dynamic> getServices(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.getServices, token);
    return response;
  }

  Future<dynamic> getAnalytics(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.analytics, token);
    return response;
  }

  Future<dynamic> deleteServices(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.deleteServices, data, token);
    return response;
  }

  Future<dynamic> serachServices(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.searchServices, data, token);
    return response;
  }

  Future<dynamic> getServicesByCategory(String token, var data) async {
    dynamic response = await _network.postApiWithHeaders(
        AppUrl.getServicesByCategory, data, token);
    return response;
  }

  Future<dynamic> getServiceDetailsByServiceId(String token, var data) async {
    dynamic response = await _network.postApiWithHeaders(
        AppUrl.getServiceDetailsById, data, token);
    return response;
  }

  Future<dynamic> getFilteredServices(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.filterServices, data, token);
    return response;
  }

  Future<dynamic> updateServices(var data, file, String token) async {
    dynamic response = await _network.postMutiPartWithMultipleMedia(
        AppUrl.updateService, data, file, token);
    return response;
  }

  Future<dynamic> clickCount(param, String token) async {
    dynamic response = await _network.postApiWithHeadersAndParam(
        AppUrl.clickCount, param, token);
    return response;
  }

  Future<dynamic> getMyFavoriteSessions(
      String token, int page, int limit) async {
    dynamic response = await _network.getApiWithHeaders(
        "${AppUrl.getFavoriteService}?page=$page&limit=$limit", token);
    return response;
  }

  Future<dynamic> getFourSquareRecom(
      String yymmdd, String ll, List<String> queries, String radius) async {
    dynamic response = await _network.getApi(
      getRecommendationsUrl(
        version: yymmdd,
        ll: ll,
        queries: queries,
        radius: radius,
      ),
    );
    return response;
  }

  Future<dynamic> getFourSquareRecomDetail(
    String yymmdd,
    String venueID,
  ) async {
    dynamic response = await _network.getApi(
      getRecommendationsDetailUrl(
        id: venueID,
        version: yymmdd,
      ),
    );
    return response;
  }

  static String getRecommendationsDetailUrl({
    required String id,
    required String version,
  }) {
    final queryParameters = {
      'v': version,
      'oauth_token': AppUrl.fourSquareOAuthToken,
    };

    final uri = Uri.parse("${AppUrl.getFourSquareRecommendationsDetails}$id/")
        .replace(queryParameters: queryParameters);
    return uri.toString();
  }

  static String getRecommendationsUrl({
    required List<String> queries,
    required String ll,
    required String radius,
    required String version,
  }) {
    // Join multiple queries with commas
    final queryString = queries.join(',');
    final llString = ll.replaceAll(" ", ",");

    final queryParameters = {
      'v': version,
      'query': queryString,
      'll': llString,
      'radius': radius,
      'oauth_token': AppUrl.fourSquareOAuthToken,
    };

    final uri = Uri.parse(AppUrl.getFourSquareRecommendations)
        .replace(queryParameters: queryParameters);
    final encodedUri =
        uri.toString().replaceAll('%2C', ',').replaceAll("+", "");
    return encodedUri.toString();
  }
}
