import 'package:get/get.dart';

import 'app_export.dart';
void showSnackBar(
    String s,
    String string, {
      required Color backgroundColor,
       SnackPosition? snackPosition =SnackPosition.BOTTOM,
      required Color colorText,
    }) {
  Get.snackbar(
    s,
    string,
    backgroundColor: backgroundColor,
    snackPosition: snackPosition,
    colorText: colorText,
  );
}