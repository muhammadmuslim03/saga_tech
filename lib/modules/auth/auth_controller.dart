import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  // void login(BuildContext context) async {
  //   if (loginFormKey.currentState!.validate()) {
  //     //Implement logic login
  //   }
  // }
}
