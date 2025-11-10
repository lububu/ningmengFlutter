import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../core/widget/datetime_picker/custom_date_picker.dart';
import '../core/widget/datetime_picker/date_model.dart';

class DripTimeDialog extends Dialog {
  const DripTimeDialog({
    required this.onResult,
    required this.model,
    required this.theme,
    super.key,
  });

  final Function(DateTime) onResult;

  final CustomDatePickerTheme theme;

  final DatePickerModel model;

  @override
  Widget build(BuildContext context) {
    return _DatePickerComponent(
        pickerModel: model, theme: theme, onChanged: onResult);
  }
}

class _DatePickerComponent extends StatefulWidget {
  const _DatePickerComponent({
    required this.pickerModel,
    required this.theme,
    this.onChanged,
  });

  final DateChangedCallback? onChanged;

  final BasePickerModel pickerModel;

  final CustomDatePickerTheme theme;

  @override
  State<StatefulWidget> createState() {
    return _DatePickerState();
  }
}

class _DatePickerState extends State<_DatePickerComponent> {
  late FixedExtentScrollController leftScrollCtrl,
      middleScrollCtrl,
      rightScrollCtrl;

  @override
  void initState() {
    super.initState();
    refreshScrollOffset();
  }

  void refreshScrollOffset() {
    leftScrollCtrl = FixedExtentScrollController(
        initialItem: widget.pickerModel.currentLeftIndex());
    middleScrollCtrl = FixedExtentScrollController(
        initialItem: widget.pickerModel.currentMiddleIndex());
    rightScrollCtrl = FixedExtentScrollController(
        initialItem: widget.pickerModel.currentRightIndex());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.theme.backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        border: Border.all(
          color: ColorUtil.color_707070,
          width: 1,
        ),
      ),
      child: _renderPickerView(widget.theme),
    );
  }

  void _notifyDateChanged() {}

  Widget _renderPickerView(CustomDatePickerTheme theme) {
    Widget itemView = _renderItemView(theme);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _renderTitleActionsView(theme),
        itemView,
      ],
    );
  }

  Widget _renderColumnView(
    CustomDatePickerTheme theme,
    StringAtIndexCallBack stringAtIndexCB,
    ScrollController scrollController,
    int layoutProportion,
    ValueChanged<int> selectedChangedWhenScrolling,
    ValueChanged<int> selectedChangedWhenScrollEnd,
  ) {
    return Expanded(
      flex: layoutProportion,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        height: theme.containerHeight,
        child: NotificationListener(
          onNotification: (ScrollNotification notification) {
            if (notification.depth == 0 &&
                notification is ScrollEndNotification &&
                notification.metrics is FixedExtentMetrics) {
              final FixedExtentMetrics metrics =
                  notification.metrics as FixedExtentMetrics;
              final int currentItemIndex = metrics.itemIndex;
              selectedChangedWhenScrollEnd(currentItemIndex);
            }
            return false;
          },
          child: CupertinoPicker.builder(
            magnification: theme.itemScale,
            backgroundColor: Colors.transparent,
            scrollController: scrollController as FixedExtentScrollController,
            itemExtent: theme.itemHeight,
            selectionOverlay: null,
            squeeze: 1,
            onSelectedItemChanged: (int index) {
              selectedChangedWhenScrolling(index);
            },
            useMagnifier: true,
            itemBuilder: (BuildContext context, int index) {
              final content = stringAtIndexCB(index);
              if (content == null) {
                return null;
              }
              return Container(
                height: theme.itemHeight,
                alignment: Alignment.center,
                child: Text(
                  content,
                  style: theme.itemStyle,
                  textAlign: TextAlign.start,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _renderItemView(CustomDatePickerTheme theme) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          height: theme.selectHeight,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            color: ColorUtil.color_CCF1A3C5,
          ),
        ),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                child: _renderColumnView(
                    theme,
                    widget.pickerModel.leftStringAtIndex,
                    leftScrollCtrl,
                    widget.pickerModel.layoutProportions()[0], (index) {
                  widget.pickerModel.setLeftIndex(index);
                }, (index) {
                  setState(() {
                    refreshScrollOffset();
                    _notifyDateChanged();
                  });
                }),
              ),
              Container(
                child: widget.pickerModel.layoutProportions()[1] > 0
                    ? _renderColumnView(
                        theme,
                        widget.pickerModel.middleStringAtIndex,
                        middleScrollCtrl,
                        widget.pickerModel.layoutProportions()[1], (index) {
                        widget.pickerModel.setMiddleIndex(index);
                      }, (index) {
                        setState(() {
                          refreshScrollOffset();
                          _notifyDateChanged();
                        });
                      })
                    : null,
              ),
              Container(
                child: widget.pickerModel.layoutProportions()[2] > 0
                    ? _renderColumnView(
                        theme,
                        widget.pickerModel.rightStringAtIndex,
                        rightScrollCtrl,
                        widget.pickerModel.layoutProportions()[2], (index) {
                        widget.pickerModel.setRightIndex(index);
                      }, (index) {
                        setState(() {
                          refreshScrollOffset();
                          _notifyDateChanged();
                        });
                      })
                    : null,
              ),
            ],
          ),
        )
      ],
    );
  }

  void _onConfirmClick() {
    final nowTime = DateTime.now();
    final selectTime = widget.pickerModel.finalTime() ?? nowTime;
    if (selectTime.isAfter(nowTime)) {
      MyToastUtil.showFormalToast('不能改成未来的时间呦~');
      return;
    }
    Navigator.pop(context);
    if (widget.onChanged != null) {
      widget.onChanged!(selectTime);
    }
  }

  // Title View
  Widget _renderTitleActionsView(CustomDatePickerTheme theme) {
    return SizedBox(
      height: theme.titleHeight,
      child: Padding(
        padding: const EdgeInsets.only(left: 24, right: 20, top: 29),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Text(
                  '取消',
                  style: theme.cancelStyle,
                ),
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: _onConfirmClick,
              child: Stack(
                children: [
                  Image.asset('assets/images/drip_time_circle_img.png'),
                  Positioned(
                    left: 8,
                    top: 1,
                    child: Text(
                      '确认',
                      style: theme.confirmStyle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomDatePickerTheme with DiagnosticableTreeMixin {
  final TextStyle cancelStyle;
  final TextStyle confirmStyle;
  final TextStyle itemStyle;
  final Color backgroundColor;

  final double containerHeight;
  final double titleHeight;
  final double itemHeight;

  final double itemScale;
  final double selectHeight;

  const CustomDatePickerTheme({
    this.cancelStyle = const TextStyle(
      color: ColorUtil.color_675A52,
      fontSize: 16,
    ),
    this.confirmStyle = const TextStyle(
      color: ColorUtil.color_54342F,
      fontSize: 16,
    ),
    this.itemStyle = const TextStyle(
      color: ColorUtil.color_54342F,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: 'jcytFont',
    ),
    this.backgroundColor = Colors.white,
    this.containerHeight = 300.0,
    this.titleHeight = 70.0,
    this.itemHeight = 44.8,
    this.itemScale = 1.25,
    this.selectHeight = 56,
  });
}
