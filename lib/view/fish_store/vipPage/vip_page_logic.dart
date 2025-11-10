import 'package:get/get.dart';
import 'package:mika/view/fish_store/vipPage/twoPeoplePage/two_people_page_logic.dart';
import 'onePeoplePage/one_people_page_logic.dart';
import 'vip_page_state.dart';

class VipPageLogic extends GetxController{
  final VipPageState state = VipPageState();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  /// 切换页面
  void checkPage(int pageIndex) {
    state.currentIndex.value = pageIndex;
    state.onPageController.jumpToPage(pageIndex);

    if (state.currentIndex.value == 0) {
      Get.find<OnePeoplePageLogic>().pauseAutoPlay();
      Get.find<TwoPeoplePageLogic>().resumeAutoPlay();
    } else {
      Get.find<TwoPeoplePageLogic>().pauseAutoPlay();
      Get.find<OnePeoplePageLogic>().resumeAutoPlay();
    }
  }

}
