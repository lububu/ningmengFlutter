import 'package:flutter/material.dart';

/// 可展开/收起的列表组件
///
/// 支持垂直和水平方向的列表展示，可控制显示项目数量，
/// 并在展开/收起时显示动画效果
class ExpandableListWidget extends StatefulWidget {
  /// 子组件列表
  final List<Widget> children;

  /// 收起时显示的项目数量
  final int collapsedCount;

  /// 列表方向，垂直或水平
  final Axis direction;

  /// 动画持续时间
  final Duration animationDuration;

  /// 动画曲线
  final Curve animationCurve;

  bool isExpanded = false;

   ExpandableListWidget({
    Key? key,
    required this.isExpanded,
    required this.children,
    this.collapsedCount = 2,
    this.direction = Axis.vertical,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
  }) : super(key: key);

  @override
  State<ExpandableListWidget> createState() => _ExpandableListWidgetState();
}

class _ExpandableListWidgetState extends State<ExpandableListWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.animationCurve,
    );
    if (widget.isExpanded) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        _controller.animateTo(1);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ExpandableListWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isExpanded != widget.isExpanded) {
      if (widget.isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // 如果子项数量小于等于收起时显示的数量，则不显示展开/收起按钮
    if (widget.children.length <= widget.collapsedCount) {
      return _buildList(widget.children);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildClippedList(),
      ],
    );
  }

  /// 构建列表组件
  Widget _buildList(List<Widget> children) {
    if (widget.direction == Axis.vertical) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: children
            .map((child) => KeyedSubtree(child: child))
            .toList(),
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: children
            .map((child) => KeyedSubtree(child: child))
            .toList(),
      );
    }
  }

  /// 构建带裁剪动画效果的列表
  Widget _buildClippedList() {
    // 构建完整列表
    final fullList = _buildList(widget.children);
    
    // 计算收起状态下的高度/宽度
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        if (widget.direction == Axis.vertical) {
          // 垂直方向裁剪
          return ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: _calculateHeightFactor(),
              child: fullList,
            ),
          );
        } else {
          // 水平方向裁剪
          return ClipRect(
            child: Align(
              alignment: Alignment.centerLeft,
              widthFactor: _calculateWidthFactor(),
              child: fullList,
            ),
          );
        }
      },
    );
  }

  /// 计算高度因子
  double _calculateHeightFactor() {
    // 收起时显示的比例
    final collapsedFactor = widget.collapsedCount / widget.children.length;
    
    // 插值计算当前高度因子
    return collapsedFactor + (1.0 - collapsedFactor) * _animation.value;
  }

  /// 计算宽度因子
  double _calculateWidthFactor() {
    // 收起时显示的比例
    final collapsedFactor = widget.collapsedCount / widget.children.length;
    
    // 插值计算当前宽度因子
    return collapsedFactor + (1.0 - collapsedFactor) * _animation.value;
  }

}