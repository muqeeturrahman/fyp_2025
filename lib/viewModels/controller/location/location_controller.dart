import 'package:Fate/res/components/permission_popup.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/viewModels/controller/permission/permission_controller.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  RxDouble latitude = RxDouble(40.710623);
  RxDouble longitude = RxDouble(-74.005804);
  var address = ''.obs;
  var city = ''.obs;
  final permissionController = Get.put(PermissionController());
  // late StreamSubscription<Position> _positionStreamSubscription;

  @override
  void onInit() {
    _getLocationPermission();
    super.onInit();
  }

  Future<bool> _getLocationPermission() async {
    bool result = false;
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission.name == "deniedForever") {
        Get.defaultDialog(
          backgroundColor: Colors.transparent,
          title: "",
          content: const PermissionPopUp(
            title: "Permission",
            description:
                "We need access to your location. Please tap the 'Open Settings' button and grant location permission.",
          ),
        );
        result = false;
      } else {
        result = true;
      }
    }

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      _getCurrentLocation();
      result = true;
    }
    return result;
  }

  void _getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          locationSettings:
              const LocationSettings(accuracy: LocationAccuracy.high));
      latitude.value = position.latitude;
      longitude.value = position.longitude;
      Logger.logSuccess(position.toString(), name: "Location");
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<String> getAddressFromLatLng(lat, lng) async {
    bool status = await _getLocationPermission();
    if (status) {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final placemark = placemarks[0];
        city.value = "${placemark.locality}";

        String completeAddress =
            '${placemark.street},${placemark.subLocality},${placemark.locality}, ${placemark.administrativeArea} ${placemark.postalCode}, ${placemark.country}';

        debugPrint(completeAddress.toString());
        return completeAddress;
      }
      return "Unable to get address";
    }
    return "";
  }
}
