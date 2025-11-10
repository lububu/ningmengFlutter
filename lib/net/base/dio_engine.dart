import 'package:dio/dio.dart';

import 'config.dart';

class IoEngine {

  IoEngine._privateConstructor();

  static final _singleton = IoEngine._privateConstructor();

  factory IoEngine() => _singleton;

  Dio dio({NetConfig? config, Interceptor? interceptor}) {
    return _singleton._getDio(config: config, interceptor: interceptor);
  }

  Dio _getDio({NetConfig? config, Interceptor? interceptor}) {
    final Dio dio = Dio();
    final rt = config?.receiveTimeout ?? 10;
    final ct = config?.connectTimeout ?? 6;
    dio.options = BaseOptions(
      receiveTimeout: Duration(seconds: rt),
      connectTimeout: Duration(seconds: ct)
    ); // 设置超时时间等 ...
    if(interceptor != null) {
      dio.interceptors.add(interceptor); // 添加拦截器，如 token之类，需要全局使用的参数
    }
    return dio;
  }
}