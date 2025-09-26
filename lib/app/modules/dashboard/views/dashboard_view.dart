import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scanner_reliwell/app/routes/app_pages.dart';

import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: const Text('Dashboard'),
        centerTitle: true,
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: const [
                  Text(
                    "Scan and save your data",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Files are not stable — They physically and chemically deteriorate over time.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Image Card
            controller.qrScannerController.qrText.value == ""
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      "https://i.pinimg.com/736x/71/5c/88/715c884b6047e8d46ff5d465b3d1d2c5.jpg",
                      // height: 350,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : Text(
                    "Result : ${controller.qrScannerController.qrText.value}",
                  ),
            const Spacer(),

            SizedBox(
              width: MediaQuery.of(context).size.width / 2,
              child: OutlinedButton.icon(
                onPressed: () {
                  Get.toNamed(Routes.QR_SCANNER);
                },
                icon: const Icon(Icons.qr_code_2_rounded, size: 28),
                label: const Text(
                  "Start Scan",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
            SizedBox(height: 35),
          ],
        ),
      ),
    );
  }
}
