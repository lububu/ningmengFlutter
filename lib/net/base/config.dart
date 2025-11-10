class NetConfig {
  static int nativeCatchCode = -1;

  static final excludeToken = [];

  ///
  /// YLInterceptor.addExcludeTokenApis(
  ///   ['Api/User/Login','Api/Common/GetConfigs']
  /// );
  ///
  static void addExcludeTokenApis(List<String> apis) {
    excludeToken.addAll(apis);
  }

  static String? apiToken; //服务器有token校验的话，在初始化配置的时候把上一次缓存在本地的token赋值给它

  NetConfig(this.baseUrl,
      {String? cacheApiToken,
      this.testUrl,
      this.receiveTimeout,
      this.connectTimeout,
      this.publicEnv = true}) {
    apiToken = cacheApiToken;
  }

  bool publicEnv = true;
  final String baseUrl;

  final String? testUrl;

  final int? receiveTimeout; //秒

  final int? connectTimeout; //秒
}
