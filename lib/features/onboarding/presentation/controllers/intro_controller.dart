import 'dart:async';

import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';

class IntroController extends GetxController {
  IntroController({
    this.displayDuration = const Duration(milliseconds: 1600),
    this._onComplete,
  });

  final Duration displayDuration;
  final void Function()? _onComplete;

  Timer? _navigationTimer;

  @override
  void onReady() {
    super.onReady();
    _navigationTimer = Timer(displayDuration, _navigateToOnboarding);
  }

  void _navigateToOnboarding() {
    if (isClosed) return;
    if (_onComplete != null) {
      _onComplete();
      return;
    }
    Get.offNamed<void>(AppRoutes.onboarding);
  }

  @override
  void onClose() {
    _navigationTimer?.cancel();
    super.onClose();
  }
}
