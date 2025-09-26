import 'package:get/get.dart';
import 'package:scanner_reliwell/app/modules/qr_scanner/controllers/qr_scanner_controller.dart';

class DashboardController extends GetxController {
  //TODO: Implement DashboardController
final qrScannerController = Get.put<QrScannerController>(QrScannerController());
  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
