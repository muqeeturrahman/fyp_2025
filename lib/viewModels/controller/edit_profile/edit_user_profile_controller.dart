import 'dart:io';

import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/models/login/user_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/authScreens/choose_your_group_screen.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:Fate/viewModels/controller/permission/permission_controller.dart';

import 'package:image_picker/image_picker.dart';

class EditUserProfileController extends GetxController {
  final authRepo = AuthRepository();
  final firstNameController = TextEditingController().obs;
  final lastNamepasswordController = TextEditingController().obs;
  final ageController = TextEditingController().obs;
  final genderController = TextEditingController(text: "male").obs;
  final locationController = TextEditingController().obs;
  final permissionController = Get.put(PermissionController());
  final httpProfileImage = "".obs;
  Rx<XFile> file = XFile("").obs;
  final firstNameNode = FocusNode();
  final lastNamepasswordNode = FocusNode();
  final ageNode = FocusNode();
  final genderNode = FocusNode();
  final locationNode = FocusNode();
  final userController = Get.put(UserController());
  RxDouble latitude = RxDouble(40.710623);
  RxDouble longitude = RxDouble(-74.005804);
  RxBool padActive = false.obs;

  final ImagePicker imagePicker = ImagePicker();
  UserPreferences userPreferences = UserPreferences();

  RxBool loading = false.obs;

  RxBool showPassword = true.obs;
  RxBool showConfirmPassword = true.obs;
  RxBool isSelected = false.obs;

  void setDataFromOtherController(UserController uController) {
    firstNameController.value.text =
        uController.user.value.user!.profileId!.firstName.toString();
    lastNamepasswordController.value.text =
        uController.user.value.user!.profileId!.lastName.toString();
    ageController.value.text =
        uController.user.value.user!.profileId!.age.toString();
    genderController.value.text =
        uController.user.value.user!.profileId!.gender.toString();
    locationController.value.text =
        uController.user.value.user!.profileId!.address.toString();
    httpProfileImage.value =
        uController.user.value.user!.profileId!.profileImage!.file.toString();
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

  void updateProfile() {
    loading.value = true;
    Map data = {
      'firstName': firstNameController.value.text,
      'lastName': lastNamepasswordController.value.text,
      'age': ageController.value.text.toLowerCase(),
      'gender': genderController.value.text,
      'latitude': latitude.value.toString(),
      'longitude': longitude.value.toString(),
      'address': locationController.value.text.toString(),
    };

    userPreferences.getUserToken().then((token) {
      authRepo
          .updateUserProfile(data, file.value, token.toString())
          .then((value) {
        loading.value = false;
        if (value["status"] == true) {
          userController.setUser(UserModel.fromJson(value["data"]));
          user = value["data"]["User"]["role"];
          Get.delete<EditUserProfileController>();
          Get.to(() => const ChooseYourGroupScreen(
                from: AppKeys.editVideKey,
              ));
          Utils.snackBar('SignUp', value["message"]);
        } else {
          Utils.snackBar('SignUp', value["message"]);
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
