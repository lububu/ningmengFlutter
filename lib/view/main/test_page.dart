import 'package:flutter/material.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:flutter/material.dart';


class DragDropScreen extends StatefulWidget {
  @override
  _DragDropScreenState createState() => _DragDropScreenState();
}

class _DragDropScreenState extends State<DragDropScreen> {
  bool _isInB = false;
  Offset _buttonPosition = Offset(0, 0);
  GlobalKey _aAreaKey = GlobalKey();
  GlobalKey _bAreaKey = GlobalKey();
 final aaa = ValueKey<String>("");

  void _handleDrop(BuildContext context, Offset position) {
    // 获取B区域的坐标信息
    RenderBox? bBox = _bAreaKey.currentContext?.findRenderObject() as RenderBox?;
    Offset bPosition = bBox?.localToGlobal(Offset.zero) ?? Offset.zero;
    Size bSize = bBox?.size ?? Size.zero;

    // 判断是否在B区域范围内
    if (position.dx >= bPosition.dx &&
        position.dx <= bPosition.dx + bSize.width &&
        position.dy >= bPosition.dy &&
        position.dy <= bPosition.dy + bSize.height) {
      setState(() {
        _isInB = true;
        // 计算相对B区域的坐标
        _buttonPosition = Offset(
          position.dx - bPosition.dx - 40, // 按钮宽度补偿
          position.dy - bPosition.dy - 40, // 按钮高度补偿
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('拖拽演示')),
      body: Column(
        children: [
          // A区域
          Expanded(
            key: _aAreaKey,
            child: Container(
              color: Colors.blue[100],
              child: Center(
                child: !_isInB
                    ? Draggable(
                  feedback: Material(
                    child: _buildButton(),
                    color: Colors.transparent,
                  ),
                  childWhenDragging: Opacity(
                    opacity: 0.5,
                    child: _buildButton(),
                  ),
                  onDragEnd: (details) {
                    _handleDrop(context, details.offset);
                  },
                  child: _buildButton(),
                )
                    : SizedBox.shrink(),
              ),
            ),
          ),
          // B区域
          Expanded(
            key: _bAreaKey,
            child: DragTarget(
              builder: (context, candidateData, rejectedData) {
                return Container(
                  color: Colors.orange[100],
                  child: Stack(
                    children: [
                      if (_isInB)
                        Positioned(
                          left: _buttonPosition.dx,
                          top: _buttonPosition.dy,
                          child: Draggable(
                            feedback: Material(
                              child: _buildButton(),
                              color: Colors.transparent,
                            ),
                            child: _buildButton(),
                            onDragEnd: (details) {
                              setState(() {
                                _buttonPosition += details.offset;
                              });
                            },
                          ),
                        ),
                      Center(
                        child: Text(
                          '拖放区 B',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(20),
        shape: CircleBorder(),
      ),
      onPressed: () {},
      child: Icon(Icons.touch_app, size: 40),
    );
  }
}