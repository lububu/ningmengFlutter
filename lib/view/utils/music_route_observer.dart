import 'package:flutter/cupertino.dart';
import 'package:mika/core/audio/bg_audio_player_util.dart';
import 'package:mika/route/Routes.dart';

///背景音乐路由监听，用于控制背景音乐在首页的播放与暂停
class MusicRoute<R extends Route<dynamic>> extends NavigatorObserver {
  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is R) {
      routeList.remove(route);
    }

    _changeMusic();
  }

  List<R> routeList = [];

  @override
  void didRemove(Route route, Route? previousRoute) {
    super.didRemove(route, previousRoute);
    if (route is R) {
      routeList.remove(route);
    }
    _changeMusic();
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (oldRoute is R) {
      routeList.remove(oldRoute);
    }
    if (newRoute is R) {
      routeList.add(newRoute);
    }
    _changeMusic();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is R) {
      routeList.add(route);
    }
    _changeMusic();
  }

  _changeMusic() {
    final name = routeList.lastOrNull?.settings?.name;
    if (name != Routes.home) {
      BgMusicHelper.stop();
    } else {
      BgMusicHelper.play();
    }
  }
}
