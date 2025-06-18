import 'package:Fate/data/repository/service_repository/service_repository.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  final serviceRepo = ServiceRepository();
  UserPreferences userPreferences = UserPreferences();
  RxList services = [].obs;
  RxBool loading = true.obs;

  void getAllMyFavoriteSession() {
    loading.value = true;

    userPreferences.getUserToken().then((token) {
      serviceRepo.getMyFavoriteSessions(token.toString(), 1, 2).then((value) {
        if (value["status"] == true) {
          services.clear();
          services.addAll(value["data"]["services"]);
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
        loading.value = false;
      }).onError((error, stackTrace) {
        loading.value = false;

        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}
