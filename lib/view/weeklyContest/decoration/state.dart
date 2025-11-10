import 'dart:math';

import 'package:get/get.dart';
import 'package:mika/view/main/bean/store_data.dart';

class DecorationState {
  DecorationState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var screenHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;


  //仓库选中分类
  var storeSelectCate = 0.obs;

  //仓库筛选类型
  var storeSelectType = 0.obs;

  //家具分类数据
  var parentCatList = RxList<ParentCates>();

  //家具子分类数据
  var catList = RxList<Cates>();

  //选中的大分类id
  var selectParentCatID = 0.obs;

  //选中的子分类
  var selectCatID = 0.obs;

  //选中拥有的家具
  var furniture = RxList<Furniture>();

  var editGlobalPosition = Rx<Point?>(null);
  var canSave = true.obs;

  var totalPage = 0.obs;
  var currentPage = 0.obs;

  var name = ''.obs;
  var startTime = ''.obs;
  var endTime = ''.obs;
}
