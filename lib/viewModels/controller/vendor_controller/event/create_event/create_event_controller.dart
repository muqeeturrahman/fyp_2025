import 'package:Fate/data/repository/event_repository/event_repository.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/permission/permission_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreateEventController extends GetxController {
  final eventRepo = EventRepository();
  final eventController = Get.put(EventController());
  UserPreferences userPreferences = UserPreferences();
  final ImagePicker imagePicker = ImagePicker();

  final titleController = TextEditingController().obs;
  final dateController = TextEditingController().obs;
  final descriptionController = TextEditingController().obs;
  final locationController = TextEditingController().obs;
  final timeController = TextEditingController().obs;
  final ticketUrlController = TextEditingController().obs;
  final permissionController = Get.put(PermissionController());

  RxDouble latitude = RxDouble(40.710623);
  RxDouble longitude = RxDouble(-74.005804);

  RxList fileList = [].obs;

  final titleNode = FocusNode();
  final dateNode = FocusNode();
  final descriptionNode = FocusNode();
  final locationNode = FocusNode();
  final timeNode = FocusNode();
  final ticketUrlNode = FocusNode();

  RxBool loading = false.obs;

  void getMultipleImages({bool oepnCamera = false}) async {
    bool status =
        await permissionController.requestPermission(oepnCamera: oepnCamera);
    if (status) {
      final List<XFile> selectedImage = await imagePicker.pickMultiImage();
      if (selectedImage.isNotEmpty) {
        for (var element in selectedImage) {
          fileList.add(XFile(element.path));
        }
      }
    }
  }

  void removeImage(int index) {
    fileList.removeAt(index);
  }

  void createEvent(context) {
    loading.value = true;
    Map data = {
      'title': titleController.value.text.toString(),
      'date': dateController.value.text.toString(),
      'time': timeController.value.text,
      'ticket_url': ticketUrlController.value.text,
      'description': descriptionController.value.text,
      'latitude': latitude.value.toString(),
      'longitude': longitude.value.toString(),
    };

    userPreferences.getUserToken().then((token) {
      eventRepo.createEvent(data, fileList, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          eventController.addEvent(value["data"]);
          Get.delete<CreateEventController>();
          Get.close(1);
          showDialog(
            barrierColor: AppColors.blackColor,
            context: context,
            builder: (BuildContext context) {
              return YourBookingCancelled(
                text1:
                    'The Event has Been Forwarded To \n The Administrator For Approval',
                text2: 'Upon approval, payment will be needed',
                textbutton: 'Continue',
                onpress: () {
                  Get.close(1);
                },
              );
            },
          );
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
