import 'package:get/get.dart';

class AuthController extends GetxController {
  var isLogged = false.obs;

  void login(String username, String password) {
    if (username == "admin" && password == "1234") {
      isLogged.value = true;
      Get.offAllNamed('/home');
    } else {
      Get.snackbar("Error", "Credenciales incorrectas");
    }
  }

  void logout() {
    isLogged.value = false;
    Get.offAllNamed('/login');
  }
}