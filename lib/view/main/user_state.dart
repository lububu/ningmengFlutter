import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:mika/view/main/room.dart';

import '../../bean/level_up_bean.dart';
import '../../bean/user_bean.dart';
import 'bean/store_data.dart';

class UserInfoState {

  final Rx<UserBean?> rxUser = Rx<UserBean?>(null);

  ///我的所有家具
  var mAllFurniture = RxList<Furniture>();

  ///当前场景中使用的所有家具
  var mAllInScene = RxList<Furniture>();

  ///我的装修
  var mDecorationData = RxList<Room>();

  var loadSuccess = false.obs;

  RxList<ParentCates> parentCates = RxList<ParentCates>();


  ///升级配置，来源于单独的接口
  LevelUpBean? levelUpBean;

}
