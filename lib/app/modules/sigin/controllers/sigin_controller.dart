import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:scanner_reliwell/app/api/paths.dart';
import 'package:scanner_reliwell/app/routes/app_pages.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SiginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  RxBool isVisible = true.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> loginApp() async {
    Map<String, dynamic> body = {
      "username": emailController.text,
      "password": passwordController.text,
    };
    var response = await http.post(
      Uri.parse(LOGIN_URL),
      headers: headerScanerApp,
      body: jsonEncode(body),
    );
    if (response.statusCode == 200) {
      // print("response $response ");
      final resData = jsonDecode(response.body);
      if (resData["success"] == "Success") {
        final loginId = resData["data"]["loginid"];
        final name = resData["data"]["name"];

        // Save to SharedPreferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("loginid", loginId);
        await prefs.setString("name", name);

        print("Saved loginid: $loginId, name: $name");
        Get.toNamed(Routes.DASHBOARD);
      }
      print("response  ${response.body}");
    } else {
      print("Error $response");
    }
  }
}
