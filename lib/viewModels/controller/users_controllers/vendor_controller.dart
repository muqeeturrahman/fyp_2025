import 'package:Fate/models/login/vendor_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VendorController extends GetxController {
  Rx<VendorModel> vendor = VendorModel().obs;

  setVendor(VendorModel user) {
    vendor.value = user;
  }

  ImageProvider<Object> getProfileImage() {
    final profileImage = vendor.value.user?.profileId?.profileImage?.file;
    if (profileImage == null ||
        profileImage.isEmpty ||
        profileImage == "null") {
      return const AssetImage('assets/profileImage.jpg');
    } else {
      return NetworkImage('${AppUrl.imageUrl}$profileImage');
    }
  }

  String getProfileImagePath() {
    final profileImage = vendor.value.user?.profileId?.profileImage?.file;
    if (profileImage == null ||
        profileImage.isEmpty ||
        profileImage == "null") {
      return 'assets/profileImage.jpg';
    } else {
      return '${AppUrl.imageUrl}$profileImage';
    }
  }
}
