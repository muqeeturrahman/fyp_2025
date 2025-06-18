import 'package:get/get.dart';

class NavController extends GetxController {
  RxInt navigationBarIndexValue = 0.obs;

  onItemTaapped(int index) {
    navigationBarIndexValue.value = index;
  }
}
