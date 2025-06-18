import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/data/repository/service_repository/service_repository.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/prefence_controller/prefence_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/vendor_controller/service/service_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class UpdateServiceController extends GetxController {
  final authRepo = AuthRepository();
  final serviceRepo = ServiceRepository();
  UserPreferences userPreferences = UserPreferences();
  final ImagePicker imagePicker = ImagePicker();
  final serviceController = Get.put(ServicesController());

  final serviceIDController = TextEditingController().obs;
  final titleController = TextEditingController().obs;
  final activityTypeController = TextEditingController().obs;
  final descriptionController = TextEditingController().obs;
  final locationController = TextEditingController().obs;
  final openTimeController = TextEditingController().obs;
  final closeTimeController = TextEditingController().obs;
  final budgetController = TextEditingController().obs;

  var specificServiceIndex = 0.obs;
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;

  RxList fileList = [].obs;
  List removedImages = [];
  var dropdownItems = [].obs;

  final titleNode = FocusNode();
  final activityTypeNode = FocusNode();
  final descriptionNode = FocusNode();
  final locationNode = FocusNode();
  final openTimeNode = FocusNode();
  final closeTimeNode = FocusNode();

  RxBool loading = false.obs;
  RxBool dropDownLoading = false.obs;

  void setData(data, int index, PrefenceController controller) {
    specificServiceIndex.value = index;
    data["media"].forEach((element) {
      fileList.add({
        "_id": element["_id"],
        "path": AppUrl.imageUrl + element["file"].toString(),
        "type": "Http"
      });
    });

    serviceIDController.value.text = data["_id"];
    titleController.value.text = data["title"];
    activityTypeController.value.text = data["activity_type"];
    descriptionController.value.text = data["description"];
    locationController.value.text = data["address"];
    openTimeController.value.text =
        convertUtcDateIntoTime(data["startingDate"]);
    closeTimeController.value.text = convertUtcDateIntoTime(data["endingDate"]);
    budgetController.value.text = data["budget"];
    latitude.value = data["location"]["coordinates"][1];
    longitude.value = data["location"]["coordinates"][0];

    controller.groupSizeSelectedTab.value = data["type"].toString();
    controller.selectChooseTime.value = data["time"].toString();
    controller.selectLocation.value = data["place"].toString();
    data["vibes"].forEach((element) {
      controller.selectVibeData.add(element["_id"]);
    });
    data["preferences"].forEach((element) {
      controller.selectPreferencesData.add(element["_id"]);
    });
  }

  void getMultipleImages() async {
    final List<XFile> selectedImage = await imagePicker.pickMultiImage();
    if (selectedImage.isNotEmpty) {
      for (var element in selectedImage) {
        fileList.add({
          "_id": "",
          "path": element.path,
          "xFile": XFile(element.path),
          "type": "File"
        });
      }
    }
  }

  void removeImage(int index) {
    var file = fileList[index];
    if (file["type"] == "Http") {
      removedImages.add(file["_id"]);

      fileList.removeAt(index);
      fileList;
    } else {
      fileList.removeAt(index);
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

  String convertUtcDateIntoTime(String date) {
    DateTime localDateTime =
       DateTime.parse(date).toLocal();
    String formattedTime = DateFormat('hh:mm a').format(localDateTime);
    return formattedTime;
  }

  String convertTimeIntoUtcDate(String time) {
    DateFormat dateFormat = DateFormat('yyyy-MM-dd hh:mm a');
    String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    String dateTimeString = "$currentDate $time";
    DateTime localDateTime = dateFormat.parse(dateTimeString);
    Logger.logInfo(localDateTime.toUtc().toString(), name: "UTC");
    return localDateTime.toUtc().toString();
  }

  void updateService(PrefenceController controller) {
    loading.value = true;
    Map data = {
      'ServiceId': serviceIDController.value.text.toString(),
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

    removedImages.asMap().forEach((i, image) {
      data["deletedImagesIds[$i]"] = image;
    });

    // Extract files from fileList where the type is "File"
    List<XFile> files = fileList
        .where((element) => element["type"] == "File")
        .map((element) => element["xFile"] as XFile)
        .toList();

    // Add vibes to data map
    controller.selectVibeData.asMap().forEach((i, vibe) {
      data["vibes[$i]"] = vibe;
    });

    // Add preferences to data map
    controller.selectPreferencesData.asMap().forEach((i, preference) {
      data["preferences[$i]"] = preference;
    });

    Logger.logInfo(data.toString(), name: "Service Data");
    fileList;
    userPreferences.getUserToken().then((token) {
      serviceRepo.updateServices(data, files, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          serviceController.removeAndUpdateService(
            serviceIDController.value.text,
            value["data"],
            specificServiceIndex.value,
          );
          Get.delete<UpdateServiceController>();
          Get.close(2);
          Utils.snackBar('Service', value["message"]);
        } else {
          Utils.snackBar('Service', value["message"]);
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
