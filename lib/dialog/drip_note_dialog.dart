import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/utils/text_input_limit.dart';

class DripNoteDialog extends Dialog {
  const DripNoteDialog(
      {required this.onResult, required this.defaultTex, super.key});

  final String defaultTex;
  final Function(String) onResult;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 69.h,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: ColorUtil.color_1A000000,
            offset: Offset(0, 3),
            blurRadius: 6,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: DripNoteWidget(defaultTex: defaultTex, onResult: onResult),
      ),
    );
  }
}

class DripNoteWidget extends StatefulWidget {
  const DripNoteWidget(
      {super.key, required this.defaultTex, required this.onResult});

  final String defaultTex;
  final Function(String) onResult;

  @override
  State<StatefulWidget> createState() {
    return _DripNoteStatefulWidget();
  }
}

class _DripNoteStatefulWidget extends State<DripNoteWidget> {
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _controller = TextEditingController();
  var curInput = '';
  final totalCount = 10;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.defaultTex;
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    super.dispose();
    _focusNode.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: ColorUtil.color_F7F7F7,
              borderRadius: BorderRadius.circular(20.h),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 16.w, right: 10.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      maxLength: totalCount,
                      controller: _controller,
                      cursorColor: ColorUtil.color_F3A2CC,
                      focusNode: _focusNode,
                      inputFormatters: [LengthFormatter(10)],
                      textAlign: TextAlign.left,
                      decoration: const InputDecoration(
                        counterText: '',
                        border: InputBorder.none,
                      ),
                      style: TextStyle(
                        color: ColorUtil.color_54342F,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      onChanged: (input) {
                        curInput = input;
                        setState(() {});
                      },
                    ),
                  ),
                  Text(
                    '${curInput.characters.length}/$totalCount',
                    style: TextStyle(
                      color: ColorUtil.color_C4ACAD,
                      fontSize: 12.sp,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 14.w),
        GestureDetector(
          onTap: () {
            //curInput 截断前面10位
            if (curInput.characters.length > 10) {
              curInput = curInput.substring(0, 10);
            }
            widget.onResult(curInput);
            Navigator.of(context).pop();
          },
          child: Container(
            width: 70.w,
            height: 37.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    'assets/images/mine_feedback_send_btn_yes_img.png'),
                fit: BoxFit.fill,
              ),
            ),
            // child: Center(
            //   child: Text(
            //     '确认',
            //     style: TextStyle(
            //       color: Colors.white,
            //       fontSize: 16.sp,
            //       fontWeight: FontWeight.bold,
            //     ),
            //   ),
            // ),
          ),
        ),
      ],
    );
  }
}
