import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:soxo_machine_task/core/app_images.dart';

class DetailController extends GetxController {
  var images = [
    AppImages.pizzaImage,
    AppImages.pizza1Image,
    AppImages.pizza2Image,
  ];
  late PageController pageController;
  var currentIndex = 0.obs;
  var height = 180.0.obs;
  var currentSize = "M".obs;

  @override
  void onInit() {
    pageController = PageController(viewportFraction: .5);
    super.onInit();
  }

  void changeHeight(String value) {
    switch (value) {
      case "S":
        height.value = 160;
        break;
      case "M":
        height.value = 180;
        break;
      case "L":
        height.value = 200;
        break;
      default:
        height.value = 180;
    }
  }

  void changeSize(String value) {
    switch (value) {
      case "S":
        currentSize.value = "S";
        break;
      case "M":
        currentSize.value = "M";
        break;
      case "L":
        currentSize.value = "L";
        break;
      default:
        height.value = 200;
    }
  }
}
