import 'package:get/get.dart';

class RedPointState {

  ///是否有新的未领取的任务
  var hasNewFinishTask = false.obs;

  ///闺蜜有新日记、评论了你的日记、
  var hasNewDaily = false.obs;
  var hasNewWriteDaily = false.obs;

  ///回答了默契问答时的红点提示
  var hasNewAnswer = false.obs;

  ///未撕日历、有未查看的刚刷新的宜家百货时的红点提示
  var hasNewFurniture = false.obs;

  ///今日未签约
  var todayIsNotSign = false.obs;

  ///最新的mi圈是否已完成
  var hasNewMiCircleFinish = false.obs;

  ///未读哔哔数
  var unReadChatCount = 0.obs;


  ///是否有新的互动信息
  var hasNewMail = false.obs;

  ///是否有新的官方信息
  var hasNewLetter = false.obs;

  ///有新问答
  var hasNewQuestion = false.obs;

  ///有新回答
  var hasNewAnswerQuestion = false.obs;

  ///是否可显示红点
  var canShowRedPoint = false.obs;

  ///鱼干商店未领取
  var hasNewFishPack = false.obs;
  ///钻石商店未领取
  var hasNewStonePack = false.obs;
  ///礼包商店未领取
  var hasNewCouponPack = false.obs;
  ///转盘没抽
  var hasNewLottery = false.obs;
  ///vip礼包没领取
  var hasNewVipPack = false.obs;

  ///新礼物信件
  var hasNewPackMessage  = false.obs;

}
