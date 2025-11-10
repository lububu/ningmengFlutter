
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widget/datetime_picker/date_format.dart';



/// 成绩图片
Widget returnScoreImg(String score) {
  var imgStr = '';
  switch (score) {
    case '100':
      imgStr = 'assets/images/qa_img_3.png';
      break;
    case '80':
      imgStr = 'assets/images/qa_img_4.png';
      break;
    case '60':
      imgStr = 'assets/images/qa_img_5.png';
      break;
    case '40':
      imgStr = 'assets/images/qa_img_6.png';
      break;
    default:
      imgStr = 'assets/images/qa_img_7.png';
      break;
  }
  return Positioned(
    right: 6,
    child: Image.asset(
      imgStr,
      fit: BoxFit.fill,
    ),
  );
}

/// 成绩图片
String returnScoreImgSource(String score) {
  var imgStr = '';
  switch (score) {
    case '100':
      imgStr = 'assets/images/qa_img_3.png';
      break;
    case '80':
      imgStr = 'assets/images/qa_img_4.png';
      break;
    case '60':
      imgStr = 'assets/images/qa_img_5.png';
      break;
    case '40':
      imgStr = 'assets/images/qa_img_6.png';
      break;
    default:
      imgStr = 'assets/images/qa_img_7.png';
      break;
  }
  return imgStr;
}

/// 成绩分数
Widget returnScoreNum(String score) {
  var scoreWidget;
  if (int.parse(score) > 0) {
    switch (score.length) {
      case 1:
        scoreWidget = Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 20, right: 40),
              child: Row(
                children: [
                  Image.asset(
                    width: 20.w,
                    height: 60.h,
                    returnScoreFractionImg(int.parse(score)),
                    fit: BoxFit.fitHeight,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 54,
              child: Image.asset(
                'assets/images/qa_score_num.png',
              ),
            )
          ],
        );
        break;
      case 2:
        scoreWidget = Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 20, right: 40),
              child: Row(
                children: [
                  Image.asset(
                    width: 20.w,
                    height: 60.h,
                    returnScoreFractionImg(int.parse(score.substring(0, 1))),
                    fit: BoxFit.fitHeight,
                  ),
                  Image.asset(
                    width: 20.w,
                    height: 60.h,
                    returnScoreFractionImg(int.parse(score.substring(1, 2))),
                    fit: BoxFit.fitHeight,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 54,
              left: 8,
              child: Image.asset(
                'assets/images/qa_score_num.png',
              ),
            )
          ],
        );
        break;
      case 3:
        scoreWidget = Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 20, right: 40),
              child: Row(
                children: [
                  Image.asset(
                    width: 20.w,
                    height: 60.h,
                    'assets/images/qa_score_num1.png',
                    fit: BoxFit.fitHeight,
                  ),
                  Image.asset(
                    width: 20.w,
                    height: 60.h,
                    'assets/images/qa_score_num0.png',
                    fit: BoxFit.fitHeight,
                  ),
                  Image.asset(
                    width: 20.w,
                    height: 60.h,
                    'assets/images/qa_score_num0.png',
                    fit: BoxFit.fitHeight,
                  )
                ],
              ),
            ),
            Positioned(
              top: 54,
              left: 20,
              child: Image.asset(
                'assets/images/qa_score_num.png',
              ),
            )
          ],
        );
        break;
    }
  } else {
    scoreWidget = Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 20),
          child: Row(
            children: [
              Image.asset(
                width: 20.w,
                height: 60.h,
                'assets/images/qa_score_num0.png',
                fit: BoxFit.fitHeight,
              ),
            ],
          ),
        ),
        Positioned(
          top: 54,
          child: Image.asset(
            'assets/images/qa_score_num.png',
          ),
        )
      ],
    );
  }

  return scoreWidget;
}

/// 成绩分数图片
String returnScoreFractionImg(int num) {
  var imgStr = '';
  switch (num) {
    case 0:
      imgStr = 'assets/images/qa_score_num0.png';
      break;
    case 1:
      imgStr = 'assets/images/qa_score_num1.png';
      break;
    case 2:
      imgStr = 'assets/images/qa_score_num2.png';
      break;
    case 3:
      imgStr = 'assets/images/qa_score_num3.png';
      break;
    case 4:
      imgStr = 'assets/images/qa_score_num4.png';
      break;
    case 5:
      imgStr = 'assets/images/qa_score_num5.png';
      break;
    case 6:
      imgStr = 'assets/images/qa_score_num6.png';
      break;
    case 7:
      imgStr = 'assets/images/qa_score_num7.png';
      break;
    case 8:
      imgStr = 'assets/images/qa_score_num8.png';
      break;
    case 9:
      imgStr = 'assets/images/qa_score_num9.png';
      break;
  }
  return imgStr;
}