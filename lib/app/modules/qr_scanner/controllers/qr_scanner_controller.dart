import 'dart:convert';

import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:http/http.dart' as http;
import 'package:scanner_reliwell/app/api/paths.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QrScannerController extends GetxController {
  final qrText = "".obs;
  final MobileScannerController cameraController = MobileScannerController();

  final name = "".obs;
  final phone = "".obs;
  final emailId = "".obs;

  void onDetect(BarcodeCapture barcodes) {
    if (barcodes.barcodes.isNotEmpty) {
      final barcode = barcodes.barcodes.first;
      qrText.value = barcode.rawValue ?? "Unknown QR";
      cameraController.stop(); // stop after first scan
      // Parse QR value if it's JSON
      try {
        final data = jsonDecode(qrText.value);
        name.value = data["name"] ?? "";
        phone.value = data["mobileNo"] ?? "";
        emailId.value = data["emailId"] ?? "";
      } catch (e) {
        print("QR is not valid JSON: $e");
      }
      // insertData();
      // Get.back();
    }
  }

  Future<void> insertData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String sponsorNameis = prefs.getString("name") ?? '';
    print("Sponser Name is  :  $sponsorNameis");

    Map<String, dynamic> body = {
      "sponsorname": prefs.getString("name"),
      "name": name.value,
      "mobileNo": phone.value,
      "emailId": emailId.value,
    };

    final response = await http.post(
      Uri.parse(INSERT_DATA),
      body: jsonEncode(body),
      headers: headerScanerApp,
    );
    print(("QR Response ${response.body}"));
    if (response.statusCode == 200) {
      print("Data inserted");
    } else {
      print("Failed ......");
    }
  }

  @override
  void onClose() {
    cameraController.dispose();
    super.onClose();
  }
}
