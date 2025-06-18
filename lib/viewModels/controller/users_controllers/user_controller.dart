import 'package:Fate/models/login/user_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  Rx<UserModel> user = UserModel().obs;

  setUser(UserModel data) {
    user.value = data;
  }

  ImageProvider<Object> getProfileImage() {
    final profileImage = user.value.user?.profileId?.profileImage?.file;
    if (profileImage == null ||
        profileImage.isEmpty ||
        profileImage == "null") {
      return const AssetImage('assets/profileImage.jpg');
    } else {
      return NetworkImage('${AppUrl.imageUrl}$profileImage');
    }
  }

  String getProfileImagePath() {
    final profileImage = user.value.user?.profileId?.profileImage?.file;
    if (profileImage == null ||
        profileImage.isEmpty ||
        profileImage == "null") {
      return 'assets/profileImage.jpg';
    } else {
      return '${AppUrl.imageUrl}$profileImage';
    }
  }
}
