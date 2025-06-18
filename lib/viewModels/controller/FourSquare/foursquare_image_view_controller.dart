import 'package:get/get.dart';

class FourSquareImageViewController extends GetxController {
  final RxList<String> imagesList = RxList();
  RxInt current = 0.obs;

  RxString placehlderUrl = "https://placehold.co/600x400/png".obs;

  void addImages(List media) {
    imagesList.clear();
    imagesList.addAll(
      List.from(
        media.map((item) =>
            "${item["prefix"]}${item["width"]}x${item["height"]}${item["suffix"]}"),
      ),
    );
  }

  void changeCurrent(int value) {
    current.value = value;
  }

  void reLoadImage(int index) {
    // update Url to rebuild network image widget
    imagesList[index] = imagesList[index];
  }
}
