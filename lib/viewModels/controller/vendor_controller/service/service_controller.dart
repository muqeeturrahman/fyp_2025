import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/data/repository/service_repository/service_repository.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/VendorFolder/AdMobileOfVendor/ad_overview_screen_vendor.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ServicesController extends GetxController {
  final authRepo = AuthRepository();
  final serviceRepo = ServiceRepository();
  UserPreferences userPreferences = UserPreferences();
  final vendorController = Get.put(VendorController());

  RxInt startindex = 0.obs;

  RxBool loading = true.obs;
  RxBool deleteLoading = false.obs;
  RxList services = [].obs;
  RxDouble angle = 1.57.obs;

  RxMap anlyticsData = {}.obs;

  List<ChartData> getChartData() {
    return [
      ChartData(
        'MON',
        double.tryParse(anlyticsData["MonCount"].toString()) ?? 0,
        Colors.grey,
      ),
      ChartData(
        'TUE',
        double.tryParse(anlyticsData["TueCount"].toString()) ?? 0,
        Colors.grey,
      ),
      ChartData(
        'WED',
        double.tryParse(anlyticsData["WedCount"].toString()) ?? 0,
        Colors.grey,
      ),
      ChartData(
        'THU',
        double.tryParse(anlyticsData["ThuCount"].toString()) ?? 0,
        Colors.grey,
      ),
      ChartData(
        'FRI',
        double.tryParse(anlyticsData["FriCount"].toString()) ?? 0,
        Colors.grey,
      ),
      ChartData(
        'SAT',
        double.tryParse(anlyticsData["SatCount"].toString()) ?? 0,
        Colors.grey,
      ),
      ChartData(
        'SUN',
        double.tryParse(anlyticsData["SunCount"].toString()) ?? 0,
        Colors.amber,
      ),
    ];
  }

  String convertToString(dynamic input) {
    if (input == null) {
      return "...";
    }

    try {
      // Convert the input to a string
      String result = input.toString();
      return result; // Return the converted string
    } catch (e) {
      return "...";
    }
  }

  void rotateImage() {
    angle.value = (angle.value == 0.0) ? 3.14 / 2 : 0;
  }

  void getServices() {
    userPreferences.getUserToken().then((token) {
      serviceRepo.getServices(token.toString()).then((value) {
        loading.value = false;
        value;
        if (value["status"] == true) {
          services.clear();
          services.addAll(value["data"]);
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void getAnalytics() {
    userPreferences.getUserToken().then((token) {
      serviceRepo.getAnalytics(token.toString()).then((value) {
        loading.value = false;
        value;
        if (value["status"] == true) {
          anlyticsData.value = {};
          anlyticsData.value = value["data"];
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void getServicesAndAnalytics() {
    userPreferences.getUserToken().then((token) {
      // Making both API calls in parallel
      Future.wait([
        serviceRepo.getServices(token.toString()),
        serviceRepo.getAnalytics(token.toString())
      ]).then((responses) {
        var servicesResponse = responses[0];
        var analyticsResponse = responses[1];

        if (servicesResponse["status"] == true) {
          // Handle vibes response if needed
          services.clear();
          services.addAll(servicesResponse["data"]);
        } else {
          // Handle vibes error
          Utils.snackBar('Error', servicesResponse["message"].toString());
        }

        if (analyticsResponse["status"] == true) {
          anlyticsData.value = {};
          anlyticsData.value = analyticsResponse["data"];
        } else {
          // Handle preferences error
          Utils.snackBar('Error', analyticsResponse["message"].toString());
        }
        loading.value = false;
      }).onError((error, stackTrace) {
        loading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void deleteService(String serviceId) {
    deleteLoading.value = true;
    Map data = {
      "id": serviceId,
    };
    userPreferences.getUserToken().then((token) {
      serviceRepo.deleteServices(token.toString(), data).then((value) {
        deleteLoading.value = false;
        value;
        if (value["status"] == true) {
          removeService(serviceId.toString());
          Get.close(2);
          Utils.snackBar("Services", value["message"].toString());
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        deleteLoading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      deleteLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  String convertUtcDateIntoTimetoString(String date) {
    DateTime localDateTime = DateTime.parse(date).toLocal();
    String formattedTime = DateFormat('hh:mm a').format(localDateTime);
    Logger.logInfo(formattedTime.toString(), name: "amPmFormate");
    return formattedTime;
  }

  void addService(dynamic data) {
    services.insert(0, data);
  }

  void removeService(String serviceId) {
    services.removeWhere((element) => element["_id"] == serviceId);
  }

  void removeAndUpdateService(String serviceId, data, int index) {
    // services.removeWhere((element) => element["_id"] == serviceId);
    services.removeAt(index);
    services.insert(index, data);
  }
}
