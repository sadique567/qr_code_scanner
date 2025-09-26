import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../controllers/qr_scanner_controller.dart';

class QrScannerView extends GetView<QrScannerController> {
  const QrScannerView({super.key});

  @override
  Widget build(BuildContext context) {
    final double scanSize = 350; // Square size

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('QR Scanner'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Camera preview with square scanning area
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: scanSize,
                      height: scanSize,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: MobileScanner(
                        controller: controller.cameraController,
                        onDetect: controller.onDetect,
                      ),
                    ),
                  ),
                  // Optional border overlay for scanning square
                  Container(
                    width: scanSize,
                    height: scanSize,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.teal, width: 3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // --------------------------Camera And Flash -----
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: IconButton(
                      onPressed: () =>
                          controller.cameraController.toggleTorch(),
                      icon: Icon(Icons.flash_on),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: IconButton(
                      onPressed: () =>
                          controller.cameraController.switchCamera(),
                      icon: Icon(Icons.cameraswitch),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          // Result Section
          Center(
            child: Obx(
              () => Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      controller.qrText.value.isNotEmpty
                          ? Row(
                              children: [
                                Text("${controller.qrText.value}"),
                                IconButton(
                                  onPressed: () =>
                                      Clipboard.setData(
                                        new ClipboardData(
                                          text: controller.qrText.value,
                                        ),
                                      ).then((_) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'copied to your clipboard',
                                            ),
                                          ),
                                        );
                                      }),
                                  icon: Icon(Icons.copy),
                                ),
                              ],
                            )
                          : Text("Scan QR code"),
                      // Text(
                      //   controller.qrText.value.isNotEmpty
                      //       ? "${controller.qrText.value}"
                      //       : "Scan a QR code",
                      //   style: const TextStyle(
                      //     fontSize: 18,
                      //     fontWeight: FontWeight.w500,
                      //     color: Colors.teal,
                      //   ),
                      //   textAlign: TextAlign.center,
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // Floating buttons
      // floatingActionButton: Column(
      //   mainAxisAlignment: MainAxisAlignment.end,
      //   children: [
      //     FloatingActionButton(
      //       heroTag: "torch",
      //       onPressed: () => controller.cameraController.toggleTorch(),
      //       backgroundColor: Colors.teal,
      //       child: const Icon(Icons.flash_on),
      //     ),
      //     const SizedBox(height: 16),
      //     FloatingActionButton(
      //       heroTag: "switch",
      //       onPressed: () => controller.cameraController.switchCamera(),
      //       backgroundColor: Colors.teal,
      //       child: const Icon(Icons.cameraswitch),
      //     ),
      //   ],
      // ),
    );
  }
}
