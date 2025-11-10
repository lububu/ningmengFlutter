import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/phone/data/mi_circle_list_data.dart';
import 'package:mika/view/phone/widget/phone_mi_circle_detail_for_history.dart';

import '../../../utils/Analytics.dart';
import '../logic.dart';

///mi圈历史记录
class MiHistoryWidget extends StatefulWidget {
  MiHistoryWidget();

  @override
  State<StatefulWidget> createState() {
    return MiHistoryState();
  }
}

class GroupWrapper {
  final int level;
  final List<CircleItems> items;

  GroupWrapper(this.level, this.items);

  String getLevelName() {
    var stage = "";
    switch (level) {
      case 1:
        stage = "mika幼儿期";
        break;
      case 2:
        stage = "mika少年期";
        break;
      case 3:
        stage = "mika青年期";
        break;
      default:
        stage = "mika婴儿期";
    }

    return stage;
  }
}

class MiHistoryState extends State<MiHistoryWidget>
    with SingleTickerProviderStateMixin {
  final PhoneLogic logic = Get.put(PhoneLogic());
  List<GroupWrapper> mData = [];
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = logic.state.messageHistory.listen((data) {
      print("aaaaa");
      _fillData();
    });
    _fillData();
  }

  _fillData() {
    final data = logic.state.messageHistory
        .group((element) => element.level)
        .entries
        .map((e) => GroupWrapper(e.key ?? 0, e.value))
        .toList();
    data.sort((a, b) => b.level - a.level);
    print("列表数据改变");
    mData.clear();
    setState(() {
      mData.addAll(data);
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      fit: StackFit.expand,
      children: [
        Positioned(
            left: 19.w,
            right: 20.w,
            top: 68.w,
            height: 450.w,
            child: Image.asset(
              assetPath("mi_circle_bg.webp"),
              fit: BoxFit.fill,
            )),
        buildStatusBar(),
        Positioned(
            left: 19.w,
            top: 68.w,
            right: 20.w,
            bottom: 72.w,
            child: buildMessageContent()),
      ],
    );
  }

  Widget buildMessageContent() {
    if (mData.isEmpty) {
      return Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 11.w,
          children: [
            Image.asset(
                width: 95.w,
                height: 100.w,
                fit: BoxFit.fill,
                assetPath("mi_no_data_icon.webp")),
            Text(
              "mika什么也翻不到TVT",
              style: TextStyle(
                  color: const Color(0xff846065),
                  fontSize: 12.w,
                  fontFamily: FontFamily.jcytFont,
                  fontWeight: FontWeight.w700),
            ),
          ],
        ),
      );
    }
    return Container(
      padding: EdgeInsets.only( left:10.w,right: 10.w,bottom: 20.w),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: mData.length,
        itemBuilder: buildHistoryGroup),);
  }

  Widget buildHistoryGroup(BuildContext context, int index) {
    final item = mData[index];

    return Column(
      spacing: 10.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IntrinsicWidth(child: Container(
          margin: EdgeInsets.only(top: 14.w),
          alignment: Alignment.centerLeft,
          height: 21.w,
          padding: EdgeInsets.only(left: 5.w, right: 13.w),
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                      assetPath("mi_circle_history_group_bg.webp")))),
          child: Text(
            item.getLevelName(),
            style: TextStyle(
                color: Colors.white,
                fontSize: 12.w,
                fontFamily: FontFamily.jcytFont,
                fontWeight: FontWeight.w700),
          ),
        ),),
        GridView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 9.w,
                childAspectRatio: 73 / 94.0,
                crossAxisSpacing: 7.w),
            itemCount: item.items.length,
            itemBuilder: (context, index) {
              return buildItem(item.items[index]);
            })
      ],
    );
  }

  Widget buildItem(CircleItems item) {
    return GestureDetector(
      onTap: () {
        ssReportSSEEvent("mi_im", parameters: {"name":item.name});
        logic.putPage(MiCircleHistoryDetailWidget(item.id,item.hasFinished??false));
      },
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.w),
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                  color: Colors.black12,
                  offset: Offset(0.0, 2.0), //阴影xy轴偏移量
                  )
            ]),
        child: Stack(
          children: [
            Positioned(
                left: 2.w,
                bottom: 2.w,
                right: 2.w,
                height: 20.w,
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: const Color(0xffDBEBF8),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(12.w),
                          bottomRight: Radius.circular(12.w))),
                  child: Text(
                    item.name ?? "",
                    style: TextStyle(
                        color: const Color(0xff7C565B),
                        fontSize: 10.w,
                        fontFamily: FontFamily.jcytFont,
                        fontWeight: FontWeight.w700),
                  ),
                )),
            Positioned(
                left: 6.w,
                top: 6.w,
                right: 6.w,
                bottom: 28.w,
                child: Container(
                  alignment: Alignment.center,
                  child: CachedNetworkImage(imageUrl: item.img ?? ""),
                )),
            if (item.hasFinished!=true)
              Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(
                      width: 9.w,
                      height: 9.w,
                      fit: BoxFit.fill,
                      assetPath("mi_circle_history_red_point.webp"))),
          ],
        ),
      ),
    );
  }

  Widget buildStatusBar() {
    return Positioned(
      left: 19.w,
      top: 10.w,
      right: 20.w,
      height: 58.w,
      child: Container(
        padding: EdgeInsets.only(
          top: 16.w,
        ),
        color: Colors.white,
        child: Stack(
          children: [
            Positioned(
                left: 6.w,
                top: 5.w,
                child: GestureDetector(
                  onTap: () {
                    logic.backPress();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5.w),
                    child: Image.asset(
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                      assetPath("phone_back_icon.png"),
                    ),
                  ),
                )),
            Center(
              child: Text(
                "历史消息",
                style: TextStyle(
                    color: const Color(0xff7C565B),
                    fontSize: 13.w,
                    fontFamily: FontFamily.jcytFont,
                    fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
