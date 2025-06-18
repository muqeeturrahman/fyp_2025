import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/utils/logger.dart';
import 'package:get/get.dart';

class GlobalImageController extends GetxController {
  static final RxList<String> imagesList = RxList();
  static RxInt current = 0.obs;

  static void addImages(List media) async {
    imagesList.clear();
    imagesList.addAll(
      List.from(
        media.map((item) => AppUrl.imageUrl + item["file"]),
      ),
    );
  }

  static void changeCurrent(int value) {
    current.value = value;
  }

  static void reLoadImage(int index) {
    // update Url to rebuild network image widget
    imagesList[index] = imagesList[index];
    Logger.logInfo(imagesList[index].toString());
  }

  static void reset() {
    current.value = 0;
  }
}
