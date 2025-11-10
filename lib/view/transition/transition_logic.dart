import 'package:get/get.dart';

import '../../route/Routes.dart';
import 'transition_state.dart';

class TransitionLogic extends GetxController {
  final TransitionState state = TransitionState();

  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(milliseconds: 100), () {
      Get.offNamed(Routes.browse);
    });
  }
}
