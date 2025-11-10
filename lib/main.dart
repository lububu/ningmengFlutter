import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/audio/bg_audio_player_util.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/use_timer.dart';
import 'package:mika/view/main/main/logic.dart';
import 'package:mika/view/utils/music_route_observer.dart';
import 'package:mika/view/utils/my_route_observer.dart';
import 'package:oktoast/oktoast.dart';

import 'app.dart';
import 'core/audio/audio_player_util.dart';
import 'core/utils/my_sp_util.dart';
import 'global_state.dart';
import 'route/AppPages.dart';
import 'view/splash/splash_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isAndroid) {
    //仅在安卓设备上生效
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      //状态栏颜色设置为透明
      statusBarBrightness: Brightness.dark,
      //状态栏字体颜色设置为深色
      statusBarIconBrightness: Brightness.dark,
      //状态栏字体颜色设置为深色
      systemNavigationBarColor: Colors.black,
      //底部导航栏颜色设置为黑色
      systemNavigationBarIconBrightness: Brightness.light, //底部导航栏图标颜色设置为浅色
    ));
  }
  // debugPaintSizeEnabled = kDebugMode;
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await App.initRrAgreePrivacy();

  runApp(MyApp());
  print("界面创建");
}

final MainPageRoute<PageRoute> routeObserver = MainPageRoute<PageRoute>();
final MusicRoute<PageRoute> routeObserverPage = MusicRoute<PageRoute>();

final GlobalState globalStoreData = GlobalState();

// 修改为 StatefulWidget
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final userTimer = UseTimeAnalysis()..init();

  @override
  void initState() {
    print("_MyAppState initState");
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    print("_MyAppState 销毁");
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      userTimer.stopTimer();
      BgMusicHelper.stop(fromMain: false);
      AudioPlayerUtil.stopType();
    } else if (state == AppLifecycleState.resumed) {
      try {
        userTimer.startTimer();
        final um = Get.find<UserManager>();
        final mainLogic = Get.find<MainPageLogic>();

        BgMusicHelper.play(fromMain: false);

        ///息屏或home回来后需要刷新的数据，防止因为通知不到，导致数据不同步
        um.loadRedPointData();
        um.updateUserinfo();
        um.loadFishCount();
        mainLogic.doHttpGetDayTasks();
        mainLogic.checkAction();
      } catch (e) {
        print(e);
      }
    }
  }

// 在全局范围定义 navigatorKey
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    print("_MyAppState 创建");
    //填入设计稿中设备的屏幕尺寸,单位dp
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(1.0),
      ), //设置字体不随系统字体大小变化

      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return OKToast(
            child: GetMaterialApp(
              navigatorKey: navigatorKey,
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              debugShowCheckedModeBanner: false,
              themeMode: ThemeMode.dark,
              navigatorObservers: [routeObserver, routeObserverPage],
              locale: const Locale('zh', 'CN'),
              supportedLocales: const [
                Locale('zh', 'CN'),
              ],
              theme: ThemeData(
                fontFamily: 'jcytFont',
              ),
              getPages: AppPages.pages,
              title: "mika",
              home: SplashPage(),
            ),
          );
        },
      ),
    );
  }
}
