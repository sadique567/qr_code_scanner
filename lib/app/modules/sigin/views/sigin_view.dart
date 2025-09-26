import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'package:get/get.dart';
import 'package:scanner_reliwell/app/routes/app_pages.dart';
import 'package:typewritertext/typewritertext.dart';

import '../controllers/sigin_controller.dart';

class SiginView extends GetView<SiginController> {
  SiginView({super.key});
  final _formKeyUserLogin = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TypeWriter.text(
            "🔒 Login to continue.",
            maintainSize: false,
            repeat: true,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
            duration: const Duration(milliseconds: 200),
          ),
          SizedBox(height: 15),

          //           color: Colors.green[50],
          //           child: Text(
          //             "💰 I am using Wallet",
          //             style: TextStyle(
          //               fontSize: 20,
          //               fontWeight: FontWeight.bold,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            margin: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.withOpacity(0.2),
            ),
            child: Column(
              children: [
                Form(
                  key: _formKeyUserLogin,
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      TextFormField(
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          fillColor: Theme.of(context).scaffoldBackgroundColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          hintText: "Enter Email",
                          prefixIcon: Icon(Icons.email),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is Required";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      Obx(
                        () => TextFormField(
                          keyboardType: TextInputType.text,
                          controller: controller.passwordController,
                          obscureText: controller.isVisible.value,
                          decoration: InputDecoration(
                            fillColor: Theme.of(
                              context,
                            ).scaffoldBackgroundColor,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            hintText: "Enter Password",
                            prefixIcon: Icon(Icons.lock_outline),
                            suffixIcon: InkWell(
                              onTap: () {
                                controller.isVisible.value =
                                    !controller.isVisible.value;
                                print(
                                  "visible value ${controller.isVisible.value}",
                                );
                              },
                              child: Icon(
                                controller.isVisible.value
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Password";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                ElevatedButton(
                  onPressed: () {
                    controller.loginApp();
                  },
                  child: Text("Login"),
                ),
                SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        EasyLoading.showInfo("work on progress");
                      },
                      child: Text(
                        "Forget Password",
                        style: TextStyle(color: Colors.blue, fontSize: 16),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Get.offAndToNamed(Routes.SIGNUP);
                      },
                      child: Text(
                        "Don't have an account? SignUp",
                        style: TextStyle(color: Colors.blue, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
