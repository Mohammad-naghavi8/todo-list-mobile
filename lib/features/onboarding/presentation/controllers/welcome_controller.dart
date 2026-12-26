import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';

class WelcomeController extends GetxController {
  WelcomeController({this._onLogin, this._onCreateAccount, this._onBack});

  final void Function()? _onLogin;
  final void Function()? _onCreateAccount;
  final void Function()? _onBack;

  void goBack() {
    if (_onBack != null) {
      _onBack();
      return;
    }
    Get.back<void>();
  }

  void openLogin() {
    if (_onLogin != null) {
      _onLogin();
      return;
    }
    Get.toNamed<void>(AppRoutes.login);
  }

  void openCreateAccount() {
    if (_onCreateAccount != null) {
      _onCreateAccount();
      return;
    }
    Get.toNamed<void>(AppRoutes.register);
  }
}
