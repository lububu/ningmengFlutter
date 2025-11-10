
import 'drawing_path_model.dart';

/// 绘画操作实体类
class DrawingOperationBean {
  final DrawingPathModel? path;
  final bool isClear;

  DrawingOperationBean(this.path) : isClear = false;

  factory DrawingOperationBean.clearOperation() => DrawingOperationBean._internal(null, true);

  DrawingOperationBean._internal(this.path, this.isClear);

  bool get isValid => path != null || isClear;
}