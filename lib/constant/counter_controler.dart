import 'package:get/get.dart';

class CounterControler extends GetxController {
  Rx<bool> themeColor = false.obs;
  Rx<int> counter = 0.obs;
  void changeTheme() {
    themeColor.value = !themeColor.value;
  }

  void increment() {
    counter.value++;
  }

  void decrement() {
    counter.value > 0 ? counter.value-- : counter.value = 0;
  }

  void zero() {
    counter.value = 0;
  }
}
