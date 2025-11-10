
var _lastClickTime = 0;
bool fastClick({int duration = 800}){
  final currentClickTime = DateTime.now().millisecondsSinceEpoch;
  if (currentClickTime - _lastClickTime < duration) {
    return true;
  }
  _lastClickTime = currentClickTime;
  return false;
}