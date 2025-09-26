import 'package:get/get.dart';
import 'package:scanner_reliwell/app/routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    cheackSignin();
  }

  void cheackSignin() async {
    Future.delayed(Duration(seconds: 2), () {
      print("Signin called");
      Get.offAllNamed(Routes.SIGIN);
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
