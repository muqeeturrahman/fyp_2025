import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/res/app_url/app_url.dart';

class BookingRepository {
  final _network = NetworkApiService();

  Future<dynamic> bookService(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.bookingServices, data, token);
    return response;
  }

  Future<dynamic> getMyBooking(String token, String param) async {
    dynamic response = await _network.getApiWithHeadersAndParam(
        AppUrl.getBookingService, param, token);
    return response;
  }

  Future<dynamic> cancelBooking(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.cancelBooking, data, token);
    return response;
  }

  Future<dynamic> ratingServices(String token, var data) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.ratingServices, data, token);
    return response;
  }
}
