import 'package:flutter/material.dart';
import 'package:mika/view/contact/data/chat_items/chat_img_message.dart';

class Loading extends Dialog {
  Loading({this.word1, super.key});

  String? word1 = "加载中...";
  @override
  Widget build(BuildContext context) {
    return UnconstrainedBox(
      child: Container(
        width: 100,
        height: 100,
        decoration: const BoxDecoration(
            color: Color(0x99000000),
            borderRadius: BorderRadius.all(Radius.circular(10))),
        alignment: Alignment.center,
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const LoadingWidget(),
            Text(
              word1 ?? "加载中...",
              style: const TextStyle(
                  decoration: TextDecoration.none,
                  decorationColor: Colors.transparent,
                  color: Color(0xffffffff),
                  fontWeight: FontWeight.w300,
                  fontSize: 14),
            )
          ],
        ),
      ),
    );
  }
}
