#mkdir -p android/src/main/java/com/example/flutter_pigeon_plugin

flutter pub run pigeon \
  --input pigeon/device_info_service.dart \
  --dart_out lib/pigeon/device_info_service.dart \
  --objc_header_out ios/Classes/DeviceInfoService.h \
  --objc_source_out ios/Classes/DeviceInfoService.m \
  --kotlin_out android/app/src/main/kotlin/com/hankaya/mika/platformInterface/DeviceInfoService.kt \
  --java_package "com.hankaya.mika"

# 生成广告服务相关代码
flutter pub run pigeon \
  --input pigeon/ad_service.dart \
  --dart_out lib/pigeon/ad_service.dart \
  --objc_header_out ios/Runner/Classes/AdInterface.h \
  --objc_source_out ios/Runner/Classes/AdInterface.m \
  --kotlin_out android/app/src/main/kotlin/com/hankaya/mika/platformInterface/AdInterface.kt \
  --java_package "com.hankaya.mika"
