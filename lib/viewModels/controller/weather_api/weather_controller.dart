import 'package:Fate/utils/logger.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:get/get.dart';
import 'package:weather/weather.dart';

class WeatherController extends GetxController {
  final locationController = Get.put(LocationController());
  dynamic weatherData;
  final RxBool loading = true.obs;

  @override
  void onInit() {
    getWeatherDetails();
    super.onInit();
  }

  Future<void> getWeatherDetails() async {
    loading.value = true;
    WeatherFactory wf = WeatherFactory("f9db194aba24006c6d2ed03e857612cc");
    Weather w = await wf.currentWeatherByLocation(
        locationController.latitude.value, locationController.longitude.value);
    weatherData = w;
    loading.value = false;
    Logger.logInfo(w.toString());
  }
}
