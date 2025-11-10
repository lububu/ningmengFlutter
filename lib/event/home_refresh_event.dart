import '../bean/sign_contract_result.dart';

class GreetCloseEvent {
  GreetCloseEvent();
}

class HomeRefreshEvent {
  HomeRefreshEvent();
}

//日记详情
class DetalesDiaryEvent {
  DetalesDiaryEvent();
}

class RefreshDiaryEvent {
  RefreshDiaryEvent({this.year = 0,this.month = 0});
  int year;
  int month;
}

class QuestionPageRefreshEvent {
  QuestionPageRefreshEvent();
}


class PaintingPageRefreshEvent {
  PaintingPageRefreshEvent();
}

class SpeakPageRefreshEvent {
  SpeakPageRefreshEvent();
}

class PerformancePageRefreshEvent {
  PerformancePageRefreshEvent();
}


class ActAndGuessFinishEvent {
  ActAndGuessFinishEvent(this.isCorrect);
  bool isCorrect = false;
}


class SayAndGuessFinishEvent {
  SayAndGuessFinishEvent(this.isCorrect);
  bool isCorrect = false;
}

class RefreshTacitEvent {
  RefreshTacitEvent();
}

class DayQaRefreshAnswerEvent {
  DayQaRefreshAnswerEvent();
}

class DayQaGetRefreshEvent {
  DayQaGetRefreshEvent();
}

class DayQaGetAllRefreshEvent {
  DayQaGetAllRefreshEvent();
}

class DayQaGetRefreshFirstEvent {
  DayQaGetRefreshFirstEvent();
}

///首页弹出邀请
class HomeInvitationEvent {
  HomeInvitationEvent();
}

//纪念日列表页面刷新
class CommemorateRefreshEvent {
  CommemorateRefreshEvent();
}

class SignChangeEvent {}

class ClickEggChangeEvent {}

///小鱼干界面刷新
class FreshFishStoreEvent {}

///钻石界面刷新
class FreshStoneStoreEvent {}

class FreshJagsawEvent {}

class FreshBabyTaskEvent {}

class FreshDecorationEvent {}

/// 完成满周
class FullWeekCompleteEvent {
  FullWeekCompleteEvent(this.isCompleteBack);
  bool isCompleteBack = false;
}

/// 完成满月
class FullMonthCompleteEvent {
  FullMonthCompleteEvent(this.isCompleteBack);
  bool isCompleteBack = false;
}

/// 首页节日刷新
class HomeFestivalRefreshEvent {}
