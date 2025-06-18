import 'package:Fate/data/repository/search_user_repository/search_user_repository.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchUserController extends GetxController {
  final searchUserRepo = SearchUserRepository();
  var searchUserTextController = TextEditingController();
  RxBool loading = false.obs;
  final userList = [].obs;

  final UserPreferences userPreferences = UserPreferences();

  void searchUser() {
    loading.value = true;
    Map data = {"username": searchUserTextController.text};
    userPreferences.getUserToken().then((token) {
      searchUserRepo.getUserByName(data, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          // userList.addAll();
        }
        Utils.snackBar('Search', value["message"].toString());
      }).onError((error, stackTrace) {
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
      Logger.logError(error.toString());
    });
  }
}
