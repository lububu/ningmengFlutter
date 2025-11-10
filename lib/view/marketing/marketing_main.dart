import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/view/marketing/view/maketing_page_view_view.dart';
import 'package:scrollview_observer/scrollview_observer.dart';

import '../../bean/amway_list_bean.dart';
import '../../net/api.dart';
import '../../utils/Analytics.dart';
import 'bean/transformation_data.dart';

class MarketingMain extends StatefulWidget {
  const MarketingMain({super.key});

  @override
  State<MarketingMain> createState() => _MarketingMainState();
}

class _MarketingMainState extends State<MarketingMain>
    with SingleTickerProviderStateMixin {
  /// tabbar控制器
  late TabController tabController;
  /// tabbar控制器是否初始化
  var isTabControllerInit = false;

  /// 当前选中
  int _selectedIndex = 0;

  /// listview定位控制器
  late ListObserverController observerController;

  /// viewpage控制器
  final PageController pageController = PageController();

  /// 安利列表
  List<AmwayItem> amwayList = [];

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("fission_im", parameters: {"platform": '抖音','name':"一级页面"});
    doHttpGetAmwayList();
  }

  @override
  void dispose() {
    pageController.dispose();
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/marketing_main_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                MyAppBar(
                  context,
                  false,
                  title: 'Mika严选安利活动',
                  rightType: 2,
                  paddingTop: MediaQuery.of(context).padding.top,
                ),
                isTabControllerInit ?
                Container(
                    width: double.infinity,
                    height: 120.h,
                    padding: EdgeInsets.only(top: 12.h, bottom: 12.h),
                    child: TabBar(
                      controller: tabController,
                      isScrollable: true,
                      indicator: const BoxDecoration(),
                      dividerHeight: 0,
                      tabAlignment: TabAlignment.start,
                      labelPadding: EdgeInsets.zero,
                      tabs: List.generate(
                          amwayList.length, (index) => _buildAppItem(index)),
                    )): Container(
                  width: double.infinity,
                  height: 120.h,
                )
              ],
            ),
            Container(
              margin: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 145.h + 40.h),
              child: PageView.builder(
                itemCount: amwayList.length,
                controller: pageController,
                itemBuilder: (context, index) {
                  return MaketingPageViewPage(
                    platformIndex: index,
                    item: amwayList[index],
                    platformName: '${amwayList[index].platform}',
                  );
                },
                onPageChanged: (index) {
                  setState(() {
                    // 更新选中状态
                    _selectedIndex = index;
                  });
                  var platform = '';
                  switch(_selectedIndex){
                    case 0:
                      platform = '抖音';
                      break;
                    case 1:
                      platform = '小红书';
                      break;
                    case 2:
                      platform = '快手';
                      break;
                    case 3:
                      platform = '视频号';
                      break;
                    case 4:
                      platform = '哔哩哔哩';
                      break;
                    case 5:
                      platform = '微博';
                      break;
                    case 6:
                      platform = 'QQ频道';
                      break;
                  }
                  ssReportSSEEvent("fission_im", parameters: {"platform": platform,'name':"一级页面"});
                  tabController.animateTo(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建裂变app列表
  Widget _buildAppItem(int index) {
    // 计算缩放比例：选中的项目放大1.20倍，其他项目为1.0倍
    final bool isSelected = _selectedIndex == index;
    return Align(
      alignment: Alignment.center,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeInOut,
        scale: isSelected ? 1.20 : 1.0,
        child: GestureDetector(
          child: Container(
            margin: EdgeInsets.only(
                left: index == 0 ? 16.w : 8.w,
                right: index == amwayList.length - 1 ? 16.w : 8.w),
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Column(
              children: [
                Image.network(
                  '${amwayList[index].icon}',
                  width: 52.w,
                  height: 52.w,
                ),
                SizedBox(height: 6.h),
                Text(
                  '${amwayList[index].platform}',
                  style: TextStyle(
                      fontSize: isSelected ? 13.sp : 11.sp,
                      color: ColorUtil.color_845D5B,
                      fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.normal),
                ),
              ],
            ),
          ),
          onTap: () {
            setState(() {
              _selectedIndex = index;
            });
            pageController.jumpToPage(index);
          },
        ),
      ),
    );
  }

  /// 获取安利活动数据
  doHttpGetAmwayList() {
    Api.post((client) {
      return client.listAmway();
    }, isShowDialog: true).then((result) {
      if (result != null) {
        setState(() {
          amwayList = result.items!;
          tabController = TabController(length: amwayList.length, vsync: this);
          tabController.addListener(() {
            if (tabController.indexIsChanging) {
              setState(() => _selectedIndex = tabController.index);
            }
          });
          isTabControllerInit = true;
        });
      }
    });
  }
}
