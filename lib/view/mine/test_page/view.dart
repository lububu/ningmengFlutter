import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'logic.dart';
import 'state.dart';

class TestPage extends StatelessWidget {
  TestPage({Key? key}) : super(key: key);

  final TestLogic logic = Get.put(TestLogic());
  final TestState state = Get.find<TestLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(top: 20),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: const Text('返回'),
            ),
            const SizedBox(
              height: 20,
            ),
            TextField(keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  hintText: "请输入足迹id",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)))),
              controller: logic.controller,
            ),
            TextButton(
                onPressed: () {
                  logic.addFoot();
                },
                child: const Text("添加足迹")),
            TextButton(
                onPressed: () {
                  logic.addYoke();
                },
                child: const Text("添加yoke"))
          ],
        ),
      ),
    );
  }
}
