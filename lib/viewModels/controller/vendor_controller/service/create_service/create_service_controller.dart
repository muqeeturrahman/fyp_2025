import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/data/repository/service_repository/service_repository.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/prefence_controller/prefence_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:Fate/viewModels/controller/vendor_controller/service/service_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class CreateServiceController extends GetxController {
  final authRepo = AuthRepository();
  final serviceRepo = ServiceRepository();
  UserPreferences userPreferences = UserPreferences();
  final vendorController = Get.put(VendorController());
  final ImagePicker imagePicker = ImagePicker();
  final serviceController = Get.put(ServicesController());

  final titleController = TextEditingController().obs;
  final activityTypeController = TextEditingController().obs;
  final descriptionController = TextEditingController().obs;
  final locationController = TextEditingController().obs;
  final openTimeController = TextEditingController().obs;
  final closeTimeController = TextEditingController().obs;
  final budgetController = TextEditingController().obs;

  RxDouble latitude = RxDouble(40.710623);
  RxDouble longitude = RxDouble(-74.005804);

  RxList fileList = [].obs;
  var dropdownItems = [].obs;

  final titleNode = FocusNode();
  final activityTypeNode = FocusNode();
  final descriptionNode = FocusNode();
  final locationNode = FocusNode();
  final openTimeNode = FocusNode();
  final closeTimeNode = FocusNode();

  RxBool loading = false.obs;
  RxBool dropDownLoading = false.obs;

  void getMultipleImages() async {
    final List<XFile> selectedImage = await imagePicker.pickMultiImage();
    if (selectedImage.isNotEmpty) {
      for (var element in selectedImage) {
        fileList.add(XFile(element.path));
      }
    }
  }

  void getCategories() {
    dropDownLoading.value = true;

    userPreferences.getUserToken().then((token) {
      authRepo.getCategories(token.toString()).then((value) {
        dropDownLoading.value = false;
        value;
        dropdownItems.addAll(value["data"]);
      }).onError((error, stackTrace) {
        dropDownLoading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      dropDownLoading.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  String convertTimeIntoUtcDate(String time) {
    DateFormat dateFormat = DateFormat('yyyy-MM-dd hh:mm a');
    String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    String dateTimeString = "$currentDate $time";
    DateTime localDateTime = dateFormat.parse(dateTimeString);
    Logger.logInfo(localDateTime.toUtc().toString(), name: "UTC");
    return localDateTime.toUtc().toString();
  }

  void createService(PrefenceController controller) {
    loading.value = true;

    Map data = {
      'title': titleController.value.text.toString(),
      'activity_type': activityTypeController.value.text.toString(),
      'description': descriptionController.value.text,
      'startingDate': convertTimeIntoUtcDate(openTimeController.value.text),
      'endingDate': convertTimeIntoUtcDate(closeTimeController.value.text),
      'budget': budgetController.value.text.toString(),
      'address': locationController.value.text.toString(),
      'latitude': latitude.value.toString(),
      'longitude': longitude.value.toString(),
      "type": controller.groupSizeSelectedTab.value.toString().toLowerCase(),
      "time": controller.selectChooseTime.value.toString().toLowerCase(),
      "place": controller.selectLocation.value.toString().toLowerCase(),
    };

    for (int i = 0; i < controller.selectVibeData.length; i++) {
      data["vibes[$i]"] = controller.selectVibeData[i];
    }
    for (int i = 0; i < controller.selectPreferencesData.length; i++) {
      data["preferences[$i]"] = controller.selectPreferencesData[i];
    }
    Logger.logInfo(data.toString(), name: "Service Data");

    userPreferences.getUserToken().then((token) {
      serviceRepo.createService(data, fileList, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          // vendorController.setVendor(VendorModel.fromJson(value["data"]));
          // user = value["data"]["User"]["role"];
          serviceController.addService(value["data"]);
          Get.delete<CreateServiceController>();
          Get.close(1);
          // Get.to(() => const Nav());
          Utils.snackBar('Services', value["message"]);
        } else {
          Utils.snackBar('Services', value["message"]);
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}
