import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class AuthRepository {
  final _network = NetworkApiService();

  Future<dynamic> loginApi(var data) async {
    dynamic response = await _network.postApi(AppUrl.login, data);
    return response;
  }

  Future<dynamic> signupApi(var data) async {
    dynamic response = await _network.postApi(AppUrl.register, data);
    return response;
  }

  Future<dynamic> forgotPassword(var data) async {
    dynamic response = await _network.postApi(AppUrl.forgotPassword, data);
    return response;
  }

  Future<dynamic> verifyOptCode(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.verifyOtp, data, token);
    return response;
  }

  Future<dynamic> verifyToken(String token) async {
    dynamic response =
        await _network.postApiWithoutData(AppUrl.verifyToken, token);
    return response;
  }

  Future<dynamic> deleteAccount(String token) async {
    dynamic response =
        await _network.postApiWithoutData(AppUrl.deleteAccount, token);
    return response;
  }

  Future<dynamic> resendOptCode(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.resendOtp, data, token);
    return response;
  }

  Future<dynamic> setMood(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.setMood, data, token);
    return response;
  }

  Future<dynamic> verifyForgotOtp(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.verifyForgotOtp, data, token);
    return response;
  }

  Future<dynamic> changePassword(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.changePassword, data, token);
    return response;
  }

  Future<dynamic> toggleNotifiation(var data, String token) async {
    dynamic response = await _network.postApiWithHeaders(
        AppUrl.toggleNotification, data, token);
    return response;
  }

  Future<dynamic> getVibes(String token) async {
    dynamic response = await _network.getApiWithHeaders(AppUrl.vibes, token);
    return response;
  }

  Future<dynamic> getCategories(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.getCategories, token);
    return response;
  }

  Future<dynamic> getRecommendation(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.getRecommendations, token);
    return response;
  }

  Future<dynamic> getPreferences(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.getPreferences, token);
    return response;
  }

  Future<dynamic> createProfile(var data, file, String token) async {
    dynamic response = await _network.postMultiPartWithHeaderAndFiles(
        AppUrl.createProfile, data, file, token);
    return response;
  }

  Future<dynamic> updateUserProfile(var data, file, String token) async {
    dynamic response = await _network.putMultiPartWithHeaderAndFiles(
        AppUrl.updateUserProfile, data, file, token);
    return response;
  }

  Future<dynamic> createVendorProfile(
      var data, profile, file, String token) async {
    dynamic response = await _network.postMultiPartWithHeaderAndMultipleFiles(
        AppUrl.createProfile, data, profile, file, token);
    return response;
  }

  Future<dynamic> updateVendorProfile(
      var data, profile, file, String token) async {
    dynamic response = await _network.putMultiPartWithHeaderAndMultipleFiles(
        AppUrl.updateUserProfile, data, profile, file, token);
    return response;
  }
}
