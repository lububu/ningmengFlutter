import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/act_word_list_data.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/utils/utils.dart';

///你演我猜选择题目界面
class ActWordSelectPage extends StatefulWidget {
  @override
  _ActWordSelectPageState createState() => _ActWordSelectPageState();
}

class _ActWordSelectPageState extends State<ActWordSelectPage> {
  late var statusBarHeight = 0.0;
  var selectIndex = -1;
  var words = <ActWordItems>[];
  var changeButtonBgWhite = false;

  @override
  void initState() {
    super.initState();
    setState(() {
      statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    });
    requestWords();
  }

  requestWords() async {
    var data = await Api.post((client) => client.actWordList(8));
    if (data?.items?.isNotEmpty == true) {
      setState(() {
        words = (data!.items!);
        selectIndex = -1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: statusBarHeight),
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(assetPath("act_page_bg.webp")))),
        child: Stack(
          children: [
            Positioned(
                top: 8.w,
                left: 0,
                right: 0,
                child: Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                      width: 154.w,
                      height: 25.w,
                      fit: BoxFit.fill,
                      assetPath("act_and_guess_title_icon.webp")),
                )),
            Positioned(
                top: 4.w,
                left: 12.w,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5.w),
                    child: Image.asset(
                        fit: BoxFit.fill,
                        width: 26.w,
                        height: 26.w,
                        assetPath("back_img.webp")),
                  ),
                )),
            Positioned(
                left: 16.w,
                right: 16.w,
                top: 170.w,
                child: Image.asset(
                    height: 397.w,
                    fit: BoxFit.fill,
                    assetPath("act_word_card_2_bg.webp"))),
            Positioned(
                top: 37.w,
                left: 10.w,
                right: 10.w,
                child: Image.asset(
                    width: 354.w,
                    height: 154.w,
                    fit: BoxFit.fill,
                    assetPath("act_word_select_title_icon.webp"))),
            Positioned(
                top: 124.w,
                left: 23.w,
                child: Image.asset(
                    fit: BoxFit.fill,
                    width: 68.w,
                    height: 68.w,
                    assetPath("act_word_select_icon1.webp"))),
            Positioned(
                top: 210.w, left: 40.w, right: 40.w, child: _buildGrid()),
            Positioned(
                bottom: 108.w,
                left: 59.w,
                child: Image.asset(
                    fit: BoxFit.fill,
                    width: 58.w,
                    height: 58.w,
                    assetPath("act_word_select_change_icon.webp"))),
            Positioned(
                left: 18.w, bottom: 54.w, child: buildChangeGroupButton()),
            Positioned(
                bottom: 108.w,
                right: 82.w,
                child: Image.asset(
                    fit: BoxFit.fill,
                    width: 63.w,
                    height: 58.w,
                    assetPath("act_word_select_confirm_icon.webp"))),
            Positioned(right: 18.w, bottom: 54.w, child: buildSetButton())
          ],
        ),
      ),
    );
  }

  /// 出题按钮
  Widget buildSetButton() {
    return GestureDetector(
      child: Image.asset(
        (selectIndex >= 0)
            ? 'assets/images/act_word_confirm_select.webp'
            : "assets/images/act_word_confirm_unselect.webp",
        width: 192.w,
        height: 54.w,
      ),
      onTap: () {
        if (selectIndex < 0) {
          MyToastUtil.showFormalToast("请选择题目哦");
          return;
        }
        Get.back(result: words[selectIndex]);
      },
    );
  }

  /// 换一批
  Widget buildChangeGroupButton() {
    return GestureDetector(
      child: Container(
        width: 136.w,
        height: 54.w,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(changeButtonBgWhite
                ? 'assets/images/act_word_select_change_icon_white.png'
                : 'assets/images/act_word_select_button_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          '换一组',
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: ColorUtil.color_7C565B),
        ),
      ),
      onTapDown: (_) {
        setState(() {
          changeButtonBgWhite = true;
        });
      },
      onTapUp: (_) {
        setState(() {
          changeButtonBgWhite = false;
        });
      },
      onTap: () {
        requestWords();
      },
    );
  }

  _buildGrid() {
    return GridView.builder(
        padding: EdgeInsets.only(left: 0, right: 0, top: 10.w, bottom: 10.w),
        shrinkWrap: true,
        itemCount: words.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15.w,
            mainAxisSpacing: 11.w,
            childAspectRatio: 2.33333),
        itemBuilder: (BuildContext context, int index) =>
            _buildItem(context, index));
  }

  _buildItem(BuildContext context, int index) {
    final item = words[index];
    return GestureDetector(
      onTap: () {
        setState(() {
          if (selectIndex == index) {
            selectIndex = -1;
          } else {
            selectIndex = index;
          }
        });
      },
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.only(top: 9.w),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage((selectIndex == index)
                ? 'assets/images/act_word_item_select.webp'
                : 'assets/images/act_word_item_unselect.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Text(
          item.title,
          style: TextStyle(fontSize: 14.sp, color: ColorUtil.color_7C565B),
        ),
      ),
    );
  }
}
