import 'package:Fate/data/repository/event_repository/event_repository.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:Fate/viewModels/controller/permission/permission_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UpdateEventController extends GetxController {
  final eventRepo = EventRepository();
  final eventController = Get.put(EventController());
  UserPreferences userPreferences = UserPreferences();
  final ImagePicker imagePicker = ImagePicker();

  final eventIDController = TextEditingController().obs;
  final titleController = TextEditingController().obs;
  final dateController = TextEditingController().obs;
  final descriptionController = TextEditingController().obs;
  final addressController = TextEditingController().obs;
  final timeController = TextEditingController().obs;
  final ticketUrlController = TextEditingController().obs;
  final permissionController = Get.put(PermissionController());
  final locationController = Get.put(LocationController());

  var latitude = 0.0.obs;
  var longitude = 0.0.obs;

  RxList fileList = [].obs;
  List removedImages = [];

  final titleNode = FocusNode();
  final dateNode = FocusNode();
  final descriptionNode = FocusNode();
  final locationNode = FocusNode();
  final timeNode = FocusNode();
  final ticketUrlNode = FocusNode();

  RxBool loading = false.obs;

  void setData(data) async {
    data["media"].forEach((element) {
      fileList.add({
        "_id": element["_id"],
        "path": AppUrl.imageUrl + element["file"].toString(),
        "type": "Http"
      });
    });

    eventIDController.value.text = data["_id"];
    titleController.value.text = data["title"];
    dateController.value.text = data["date"];
    descriptionController.value.text = data["description"];
    timeController.value.text = data["time"];
    ticketUrlController.value.text = data["ticket_url"];
    latitude.value = data["location"]["coordinates"][1];
    longitude.value = data["location"]["coordinates"][0];
    addressController.value.text = await locationController
        .getAddressFromLatLng(latitude.value, longitude.value);

    debugPrint("hh");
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

  void onReloadImage(int index) {
    // update list to rebuild the widget
    fileList[index] = fileList[index];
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

  void updateEvent(BuildContext context) {
    loading.value = true;
    Map data = {
      'eventId': eventIDController.value.text.toString(),
      'title': titleController.value.text.toString(),
      'date': dateController.value.text.toString(),
      'time': timeController.value.text,
      'ticket_url': ticketUrlController.value.text,
      'description': descriptionController.value.text,
      'latitude': latitude.value.toString(),
      'longitude': longitude.value.toString(),
    };

    for (int i = 0; i < removedImages.length; i++) {
      data["deletedImagesIds[$i]"] = removedImages[i];
    }
    List files = [];
    for (var element in fileList) {
      if (element["type"] == "File") {
        files.add(element["xFile"]);
      }
    }
    fileList;
    userPreferences.getUserToken().then((token) {
      eventRepo.updateMyEvent(data, files, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          eventController.removeAndUpdateEvent(
              eventIDController.value.text, value["data"]);
          Get.delete<UpdateEventController>();
          showDialog(
              barrierColor: AppColors.blackColor,
              // ignore: use_build_context_synchronously
              context: context,
              builder: (BuildContext context) {
                return YourBookingCancelled(
                  text1: '   Successful',
                  text2: 'Event Updated Successfully',
                  textbutton: 'Go Back',
                  onpress: () {
                    Get.close(3);
                  },
                );
              });
        } else {
          Utils.snackBar('Event', value["message"]);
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
