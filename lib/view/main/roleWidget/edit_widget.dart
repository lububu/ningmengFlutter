import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/view/main/bean/store_data.dart';

import '../main/logic.dart';

class EditWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return EditState();
  }
}

class EditState extends State<EditWidget> {
  final MainPageLogic controller = Get.find<MainPageLogic>();
  Furniture? _editFurniture;
  bool mirror = false;
  @override
  void initState() {
    super.initState();
    controller.state.inEditFurniture.listen(onEditChange);
  }

  onEditChange(Furniture? role){
      setState(() {
        _editFurniture = role?.clone();
        mirror = role?.mirrorChanged??false;
      });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox();
  }
}
