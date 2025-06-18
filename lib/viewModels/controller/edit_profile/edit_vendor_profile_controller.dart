import 'dart:io';

import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/models/login/vendor_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/permission/permission_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditVendorProfileController extends GetxController {
  final authRepo = AuthRepository();
  final businessNameController = TextEditingController().obs;
  final categoryController = TextEditingController().obs;
  final ageController = TextEditingController().obs;
  final descriptionController = TextEditingController().obs;
  final locationController = TextEditingController().obs;
  final openTimeController = TextEditingController().obs;
  final closeTimeController = TextEditingController().obs;
  // final budgetController = TextEditingController().obs;
  final vendorController = Get.put(VendorController());
  final permissionController = Get.put(PermissionController());

  RxDouble latitude = RxDouble(40.710623);
  RxDouble longitude = RxDouble(-74.005804);
  final httpProfileImage = "".obs;

  Rx<XFile> file = XFile("").obs;
  RxList fileList = [].obs;
  List removedImages = [];
  var dropdownItems = [].obs;

  final firstNameNode = FocusNode();
  final lastNamepasswordNode = FocusNode();
  final ageNode = FocusNode();
  final genderNode = FocusNode();
  final locationNode = FocusNode();

  final ImagePicker imagePicker = ImagePicker();
  UserPreferences userPreferences = UserPreferences();

  RxBool loading = false.obs;
  RxBool dropDownLoading = false.obs;

  RxBool showPassword = true.obs;
  RxBool showConfirmPassword = true.obs;
  RxBool isSelected = false.obs;

  void setDataFromOtherController(VendorController vController) {
    vendorController.vendor.value.user!.profileId!.portfolio
        ?.forEach((element) {
      fileList.add({
        "_id": element.sId,
        "path": AppUrl.imageUrl + element.file.toString(),
        "type": "Http"
      });
    });
    latitude.value = vController.vendor.value.user!.profileId!.latitude!;
    longitude.value = vController.vendor.value.user!.profileId!.longitude!;
    httpProfileImage.value =
        vController.vendor.value.user!.profileId!.profileImage!.file.toString();
    // budgetController.value.text =
    //     vController.vendor.value.user!.profileId!.buget.toString();
    businessNameController.value.text =
        vController.vendor.value.user!.profileId!.bussinessName.toString();
    categoryController.value.text =
        vController.vendor.value.user!.profileId!.bussinessCategory.toString();
    descriptionController.value.text = vController
        .vendor.value.user!.profileId!.bussinessDescription
        .toString();
    locationController.value.text =
        vController.vendor.value.user!.profileId!.address.toString();
    openTimeController.value.text =
        vController.vendor.value.user!.profileId!.openTime.toString();
    closeTimeController.value.text =
        vController.vendor.value.user!.profileId!.closeTime.toString();
    // budgetController.value.text = vController.vendor.value.user..toString();
  }

  ImageProvider<Object> getProfileImage() {
    final profileImage = httpProfileImage.value;
    if (file.value.path == "") {
      if (profileImage.isEmpty || profileImage == "null") {
        return const AssetImage('assets/profileImage.jpg');
      } else {
        return NetworkImage('${AppUrl.imageUrl}$profileImage');
      }
    } else {
      return FileImage(File(file.value.path));
    }
  }

  void toggleShowPassword() => showPassword.value = !showPassword.value;
  void toggleShowConfirmPassword() =>
      showConfirmPassword.value = !showConfirmPassword.value;
  void toggleCheck() => isSelected.value = !isSelected.value;

  void getMultipleImages() async {
    bool status =
        await permissionController.requestPermission(oepnCamera: false);
    if (status) {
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
  }

  void getImages({bool oepnCamera = false}) async {
    bool status =
        await permissionController.requestPermission(oepnCamera: oepnCamera);
    if (status) {
      final XFile? selectedImage = await imagePicker.pickImage(
        source: oepnCamera ? ImageSource.camera : ImageSource.gallery,
      );
      if (selectedImage != null) {
        file.value = XFile(selectedImage.path);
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

  void updateVendorProfile() {
    loading.value = true;
    Map data = {
      'bussinessName': businessNameController.value.text,
      'bussinessCategory': categoryController.value.text,
      'bussinessDescription': descriptionController.value.text,
      // 'buget': budgetController.value.text,
      'latitude': latitude.value.toString(),
      'longitude': longitude.value.toString(),
      'openTime': openTimeController.value.text,
      'closeTime': closeTimeController.value.text,
      'address': locationController.value.text.toString(),
    };

    for (int i = 0; i < removedImages.length; i++) {
      data["deleteportfolio[$i]"] = removedImages[i];
    }

    userPreferences.getUserToken().then((token) {
      authRepo
          .updateVendorProfile(data, file.value, fileList, token.toString())
          .then((value) {
        loading.value = false;
        if (value["status"] == true) {
          vendorController.setVendor(VendorModel.fromJson(value["data"]));
          user = value["data"]["User"]["role"];
          Get.to(() => const Nav());
          Get.delete<EditVendorProfileController>();
          Utils.snackBar('Profile', value["message"]);
        } else {
          Utils.snackBar('Profile', value["message"]);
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
