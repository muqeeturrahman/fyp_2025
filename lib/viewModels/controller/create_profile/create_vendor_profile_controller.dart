import 'dart:io';

import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/models/login/vendor_model.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/permission/permission_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreateVendorProfileController extends GetxController {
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

  Rx<XFile> file = XFile("").obs;
  RxList fileList = [].obs;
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

  void toggleShowPassword() => showPassword.value = !showPassword.value;
  void toggleShowConfirmPassword() =>
      showConfirmPassword.value = !showConfirmPassword.value;
  void toggleCheck() => isSelected.value = !isSelected.value;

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

  ImageProvider<Object> getProfileImage() {
    if (file.value.path == "") {
      return const AssetImage('assets/profileImage.jpg');
    } else {
      return FileImage(File(file.value.path));
    }
  }

  void getCategories() {
    dropDownLoading.value = true;

    authRepo.getCategories(localToken.toString()).then((value) {
      dropDownLoading.value = false;
      value;
      dropdownItems.addAll(value["data"]);
    }).onError((error, stackTrace) {
      dropDownLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void createVendorProfile() {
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

    authRepo
        .createVendorProfile(
            data, file.value, fileList, localToken.value.toString())
        .then((value) {
      loading.value = false;
      if (value["status"] == true) {
        userPreferences.saveUserToken(value["data"]["token"]);
        vendorController.setVendor(VendorModel.fromJson(value["data"]));
        user = value["data"]["User"]["role"];
        notificationONOFF.value = value["data"]["User"]["isNotification"];
        Get.to(() => const Nav());
        Get.delete<CreateVendorProfileController>();
        Utils.snackBar('Profile', value["message"]);
      } else {
        Utils.snackBar('Profile', value["message"]);
      }
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}
