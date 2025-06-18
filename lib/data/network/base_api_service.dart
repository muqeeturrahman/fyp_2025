import 'package:image_picker/image_picker.dart';

abstract class BaseApiService {
  Future<dynamic> getApi(String url);
  Future<dynamic> getApiWithHeaders(String url, String token);
  Future<dynamic> getApiWithHeadersAndParam(String url, String param, String token);
  Future<dynamic> deleteApiWithHeadersAndBody(
      String url, String token, dynamic data);
  Future<dynamic> postApi(String url, dynamic data);
  Future<dynamic> postApiWithHeadersAndParam(String url, String param, String token);

  Future<dynamic> postApiWithHeaders(String url, dynamic data, String token);
  Future<dynamic> postApiWithoutData(String url, String token);
  Future<dynamic> postMultiPartWithHeaderAndFiles(
      String url, dynamic data, XFile file, String token);
  Future<dynamic> putMultiPartWithHeaderAndFiles(
      String url, dynamic data, XFile file, String token);
  Future<dynamic> postMultiPartWithHeaderAndMultipleFiles(
      String url, dynamic data, profile, files, String token);
  Future<dynamic> postMutiPartWithMultipleMedia(
      String url, dynamic data, files, String token);
  Future<dynamic> putMultiPartWithHeaderAndMultipleFiles(
      String url, dynamic data, profile, files, String token);
}
