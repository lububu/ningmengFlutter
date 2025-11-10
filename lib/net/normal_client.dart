import 'package:dio/dio.dart';
import 'package:mika/bean/act_confirm_data.dart';
import 'package:mika/bean/act_word_list_data.dart';
import 'package:mika/bean/album_detail_bean.dart';
import 'package:mika/bean/album_new_image.dart';
import 'package:mika/bean/album_save_bean.dart';
import 'package:mika/bean/auto_destroy_result.dart';
import 'package:mika/bean/break_off_info.dart';
import 'package:mika/bean/decoration_list_data.dart';
import 'package:mika/bean/emoj_result.dart';
import 'package:mika/bean/global_config.dart';
import 'package:mika/bean/image_check_result.dart';
import 'package:mika/bean/new_interaction.dart';
import 'package:mika/bean/order_status_data.dart';
import 'package:mika/bean/other_info.dart';
import 'package:mika/bean/package_result.dart';
import 'package:mika/bean/pay_order_data.dart';
import 'package:mika/bean/phone_round_config.dart';
import 'package:mika/bean/red_hot_bean.dart';
import 'package:mika/bean/sign_info.dart';
import 'package:mika/bean/test_bean.dart';
import 'package:mika/bean/theme_activity_join_result.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/net/net_base.dart';
import 'package:mika/view/commemorate/data/commemorate_data.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/mine/data/mine_feedback_data.dart';
import 'package:mika/view/phone/data/mi_circle_list_data.dart';
import 'package:retrofit/retrofit.dart';

import '../bean/act_answer_data.dart';
import '../bean/act_answer_detail_result.dart';
import '../bean/act_chat_list.dart';
import '../bean/album_list_bean.dart';
import '../bean/all_furniture_bean.dart';
import '../bean/amway_list_bean.dart';
import '../bean/baby_task_bean.dart';
import '../bean/bey_room.dart';
import '../bean/ccontribute_bean.dart';
import '../bean/comment_bean.dart';
import '../bean/competition_entry_bean.dart';
import '../bean/complete_task_bean.dart';
import '../bean/current_activity_bean.dart';
import '../bean/current_activity_good_bean.dart';
import '../bean/day_qa_bean.dart';
import '../bean/day_task_bean.dart';
import '../bean/design_detail_bean.dart';
import '../bean/design_make_bean.dart';
import '../bean/diamond_page_buy_bean.dart';
import '../bean/diamond_roulette_bean.dart';
import '../bean/diamond_to_fish_bean.dart';
import '../bean/diary_bean.dart';
import '../bean/diary_mood_bean.dart';
import '../bean/exchange_bblueprint_bean.dart';
import '../bean/exchange_bean.dart';
import '../bean/exchange_fish_good_bean.dart';
import '../bean/festival_finish_bean.dart';
import '../bean/finish_footstep_to_tale_bean.dart';
import '../bean/fish_store.dart';
import '../bean/game_bean.dart';
import '../bean/group_tacit_questions_bean.dart';
import '../bean/head_list_bean.dart';
import '../bean/interaction_bean.dart';
import '../bean/interaction_message_bean.dart';
import '../bean/join_detail_bean.dart';
import '../bean/level_up_bean.dart';
import '../bean/list_award_bean.dart';
import '../bean/list_vip_good_bean.dart';
import '../bean/list_work_bean.dart';
import '../bean/lllustrated_award_bean.dart';
import '../bean/lllustrated_bean.dart';
import '../bean/lllustrated_details_bean.dart';
import '../bean/make_list_bean.dart';
import '../bean/meme_question_bean.dart';
import '../bean/message_bean.dart';
import '../bean/mika_festivals_bean.dart';
import '../bean/mika_footstep_bean.dart';
import '../bean/mika_footstep_by_time_bean.dart';
import '../bean/mika_tales_bean.dart';
import '../bean/modify_bean.dart';
import '../bean/mutual_mika_bean.dart';
import '../bean/new_footstep_bean.dart';
import '../bean/new_tale_bean.dart';
import '../bean/official_message_bean.dart';
import '../bean/offline_time_result.dart';
import '../bean/operate_diary_bean.dart';
import '../bean/page_pack_messages_bean.dart';
import '../bean/phone_store.dart';
import '../bean/picture_question_bean.dart';
import '../bean/picture_question_set_bean.dart';
import '../bean/picture_question_submit_bean.dart';
import '../bean/question_item_bean.dart';
import '../bean/questions_bean.dart';
import '../bean/read_letter_bean.dart';
import '../bean/read_pack_message_bean.dart';
import '../bean/regard_activitie_bean.dart';
import '../bean/roulette_lottery_bean.dart';
import '../bean/say_and_guess_answer_result.dart';
import '../bean/say_and_guess_chat_list.dart';
import '../bean/say_and_guess_confirm.dart';
import '../bean/say_and_guess_result.dart';
import '../bean/sign_contract_result.dart';
import '../bean/spend_fish_bean.dart';
import '../bean/stone_store_bean.dart';
import '../bean/tacit_audio_bean.dart';
import '../bean/tacit_main_bean.dart';
import '../bean/tacit_perform_bean.dart';
import '../bean/tacit_picture_answer_bean.dart';
import '../bean/tacit_picture_bean.dart';
import '../bean/tacit_picture_detail_bean.dart';
import '../bean/tacit_picture_hint_bean.dart';
import '../bean/tacit_questions_bean.dart';
import '../bean/tacit_questions_complete_bean.dart';
import '../bean/tacit_questions_single_bean.dart';
import '../bean/take_good_bean.dart';
import '../bean/take_join_award_bean.dart';
import '../bean/take_regard_activity_award_bean.dart';
import '../bean/take_stone_good_bean.dart';
import '../bean/take_vip_daily_award_bean.dart';
import '../bean/take_voted_award_bean.dart';
import '../bean/update_custom_head_bean.dart';
import '../bean/version_up_bean.dart';
import '../bean/vote_detail_bean.dart';
import '../bean/witch_poison_result.dart';

part 'normal_client.g.dart'; //这行代码必须先配置，配置规则就是该文件的后缀从.dart=>.g.dart

///1
/// 该类就是实际业务的API接口；创建或者修改后需要执行如下命令更新：dart pub run build_runner build
/// 官方文档：https://github.com/trevorwang/retrofit.dart
///
@RestApi()
abstract class NormalClient {
  factory NormalClient(Dio dio, {String baseUrl}) = _NormalClient;

  @GET('sug?code=utf-8&q=watch')
  Future<NetBase<TestBean>> test();

  /// 临时用户登录接口
  @POST('/api/account/deviceLogin')
  Future<NetBase<UserBean>> devicesLogin();

  /// 登录
  @POST('/api/account/login')
  Future<NetBase<UserBean>> login(
    @Field('uid') String uid,
    @Field('loginWay') String loginWay,
    @Field('unionId') String? unionId,
    @Field('name') String? name,
    @Field('head') String? head,
    @Field('gender') String? gender,
    @Field('openid') String? openid,
    @Field('authorizationCode') String? authorizationCode,
  );

  /// 获取测试环境用户登录信息
  @POST('/api/User/loginUserInfo')
  Future<NetBase<UserBean>> updateUserinfoForTest();

  /// 修改个人信息（登录后跳转的修改用）
  @POST('/api/user/updateUserInfo')
  Future<NetBase<ModifyBean>> modifyUserInfo(
      @Field('name') String name,
      @Field('gender') String gender,
      @Field('head') String head,
      @Field('birthday') String birthday,
      @Field('constellation') String constellation);

  /// 修改个人信息（从闺蜜证点击进去的修改用）
  @POST('/api/user/updateMikaInfo')
  Future<NetBase<ModifyBean>> modifyMikaInfo(
      @Field('name') String name,
      @Field('gender') String gender,
      @Field('head') String head,
      @Field('birthday') String birthday,
      @Field('constellation') String constellation,
      @Field('time') String time);

  /// 获取另一方信息
  @POST('/api/user/loadOther')
  Future<NetBase<OtherInfo>> loadOther(@Field('otherCode') String otherCode);

  /// 确认绑定
  @POST('/api/user/bindMika')
  Future<NetBase<String>> bindMika(@Field('otherCode') String otherCode);

  /// 恢复绑定
  @POST('/api/user/restore')
  Future<NetBase<String>> reBindMika(@Field('otherCode') String otherCode);

  ///获取个人中心反馈列表
  @POST('/api/feedback/list')
  Future<NetBase<MineFeedBackData>> requestFeedbackList(
    @Field('page') int page,
    @Field('size') int size,
  );

  ///添加反馈
  @POST('/api/feedback/add')
  Future<NetBase<String?>> addFeedback(
    @Field('text') String text,
  );

  ///解除绑定
  @POST('/api/user/unBindMika')
  Future<NetBase<String>> unBindMika(
    @Field('otherCode') String otherCode,
  );

  ///纪念日列表
  @POST('/api/record/listAnniversary')
  Future<NetBase<CommemorateData>> requestAnniversaryList();

  ///保存或者编辑纪念日  id为nil 即是新增
  @POST('/api/record/saveAnniversary')
  Future<NetBase<String?>> saveAnniversary(
    @Field('id') int? id,
    @Field('name') String name,
    @Field('date') String date,
    @Field('isRepeat') bool isRepeat,
    @Field('style') int style,
  );

  ///删除纪念日
  @POST('/api/record/deleteAnniversary')
  Future<NetBase<String>> deleteAnniversary(
    @Field('id') int id,
  );

  ///相册列表
  @POST('/api/record/listAlbum')
  Future<NetBase<AlbumListBean>> requestAlbumList();

  ///保存相册
  /// coverType: 封面图类型(1-最新照片,2-固定封面)
  @POST('/api/record/saveAlbum')
  Future<NetBase<AlbumSaveBean>> requestSaveAlbum(
    @Field('albumId') int? albumId,
    @Field('name') String name,
    @Field('cover') String cover,
    @Field('coverType') int coverType,
  );

  ///相册最新照片
  @POST('/api/record/albumFirstPicture')
  Future<NetBase<AlbumNewImage>> requestAlbumCover(
    @Field('id') int albumId,
  );

  ///置顶相册
  @POST('/api/record/topAlbum')
  Future<NetBase<String>> requestTopAlbum(
    @Field('albumId') int albumId,
  );

  ///删除相册
  @POST('/api/record/deleteAlbum')
  Future<NetBase<String>> requestDeleteAlbum(
    @Field('albumId') int albumId,
  );

  ///相册详情
  @POST('/api/record/albumDetail')
  Future<NetBase<AlbumDetailBean>> requestAlbumDetail(
    @Field('id') int albumId,
  );

  ///相册上传照片
  @POST('/api/record/addAlbumItem')
  Future<NetBase<String>> requestAddAlbumItem(
    @Field('albumId') int albumId,
    @Field('items') List<AlbumUploadItemBean> items,
  );

  ///编辑相册内容（时间，随笔）
  @POST('/api/record/updateAlbumItem')
  Future<NetBase<AlbumSaveBean>> requestUpdateAlbumItem(
    @Field('id') int id,
    @Field('note') String? note,
    @Field('time') String? time,
  );

  ///根据ids批量删除相册内容
  @POST('/api/record/deleteAlbumItem')
  Future<NetBase<String>> requestDeleteAlbumItem(
    @Field('ids') List<int> ids,
  );

  ///创建日记
  @POST('/api/record/createDiary')
  Future<NetBase<OperateDiaryBean>> createDiary(
    @Field('id') int? id,
    @Field('mood') String mood,
    @Field('name') String? name,
    @Field('content') String? content,
    @Field('image') String? image,
    @Field('time') String? time,
  );

  ///获取聊天emoj
  @POST('/api/content/listEmoji')
  Future<NetBase<EmojResult>> requestEmojResult();

  ///获取你演我猜表演方emoji
  @POST('/api/content/listEmojiPerform')
  Future<NetBase<EmojResult>> requestActorEmojResult();

  ///获取日记列表
  @POST('/api/record/listDiary')
  Future<NetBase<DiaryBean>> listDiary(
    @Field('page') int page,
    @Field('size') int size,
  );

  ///获取日记列表-根据日期
  @POST('/api/record/listDiaryByMidTime')
  Future<NetBase<DiaryBean>> listDiaryByMidTime(
    @Field('time') String time,
    @Field('isDownward') bool isDownward,
    @Field('count') int count,
  );

  ///获取最近心情
  @POST('/api/record/listDiaryMood')
  Future<NetBase<DiaryMoodBean>> listDiaryMood(
    @Field('startTime') String startTime,
    @Field('endTime') String endTime,
  );

  ///评论日记
  @POST('/api/record/commentDiary')
  Future<NetBase<CommentBean>> commentDiary(
    @Field('content') String content,
    @Field('diaryId') String diaryId,
  );

  ///删除日记
  @POST('/api/record/deleteDiary')
  Future<NetBase<String?>> deleteDiary(
    @Field('id') int id,
  );

  ///注销
  @POST('/api/user/cancel')
  Future<NetBase<String?>> logoff();

  ///我的家具列表
  @POST('/api/Furniture/ListUserFurniture')
  Future<NetBase<StoreData>> requestMuFurniture();

  ///我的家具列表增量获取
  @POST('/api/Furniture/listUserFurnitureByUpdateTime')
  Future<NetBase<StoreData>> listUserFurnitureByUpdateTime(
      @Field('updateTimestamp') int updateTimestamp, @Field('count') int count);

  ///我的装扮数据
  ///
  @POST('/api/Furniture/GetDecorations')
  @CacheControl(maxAge: 10)
  Future<NetBase<DecorationData>> requestMyDecoration();

  ///手机商店装扮数据
  ///
  @POST('/api/Furniture/ListFurniture')
  Future<NetBase<PhoneStoreData>> requestPhoneStore();

  ///保存我的装扮数据
  @POST('/api/Furniture/SaveDecoration')
  Future<NetBase<String>> saveMyDecoration(
      @Field('decorations') String decorations);

  ///消耗鱼干
  @POST('/api/mika/spendFish')
  Future<NetBase<SpendFishBean>> spendFish(
      @Field('fish') int fish, @Field('desc') String desc);

  ///消耗看广告券
  @POST('/api/mika/spendAdCoupon')
  Future<NetBase<SpendFishBean>> spendAdCoupon(@Field('desc') String desc);

  ///购买商品
  @POST('/api/Furniture/BuyFurniture')
  Future<NetBase<SpendFishBean>> beyGoods(
      @Field('furnitureId') int furnitureId, @Field('count') int count,
      {@Field('discount') double discount = 1});

  ///获得我的资产数量
  @POST('/api/mika/getCapital')
  Future<NetBase<SpendFishBean>> getFish();

  ///获得每日任务
  @POST('/api/task/ListTasks')
  Future<NetBase<DayTaskBean>> getDayTasks();

  ///完成每日任务
  @POST('/api/task/FinishTask')
  Future<NetBase<CompleteTaskBean>> completeTask(@Field('taskId') int taskId);

  ///获取今日问答列表
  @POST('/api/question/ListQuestions')
  Future<NetBase<DayQaBean>> getListQuestions(
      @Field('page') int page, @Field('size') int size);

  ///领取今日问答
  @POST('/api/question/getQuestion')
  Future<NetBase<dynamic>> getQuestion();

  ///获取问题回答列表
  @POST('/api/question/questionItems')
  Future<NetBase<QuestionItemBean>> getQuestionItems(
      @Field('questionId') int questionId,
      @Field('page') int page,
      @Field('size') int size);

  ///回答今日问答
  @POST('/api/question/answerQuestion')
  Future<NetBase<dynamic>> answerQuestion(
      @Field('questionId') int questionId, @Field('content') String content);

  ///获取mika默契问答列表
  @POST('/api/tacitQuestion/listMikaTacitQuestions')
  Future<NetBase<TacitQuestionsBean>> listMikaTacitQuestions(
      @Field('page') int page, @Field('size') int size);

  ///获取默契问答套题
  @POST('/api/tacitQuestion/listGroupTacitQuestions')
  Future<NetBase<GroupTacitQuestionsBean>> listGroupTacitQuestions();

  ///获取默契问答单题
  @POST('/api/tacitQuestion/randomTacitQuestion')
  Future<NetBase<TacitQuestionsSingleBean>> randomTacitQuestion();

  ///默契问答确认出题
  @POST('/api/tacitQuestion/confirmTacitQuestions')
  Future<NetBase<dynamic>> confirmTacitQuestions(@Field('groupId') int groupId,
      @Field('questions') List<QuestionsBean> questions);

  ///默契问答答题
  @POST('/api/tacitQuestion/answerTacitQuestion')
  Future<NetBase<TacitQuestionsCompleteBean>> answerTacitQuestion(
      @Field('tacitQuestionId') int tacitQuestionId,
      @Field('answerIndex') List<int> answerIndex);

  ///默契问答详情（阅卷完成）
  @POST('/api/tacitQuestion/tacitQuestionDetail')
  Future<NetBase<TacitQuestionsCompleteBean>> tacitQuestionDetail(
      @Field('id') int id);

  ///获取活动消息列表
  @POST('/api/message/pageMessages')
  Future<NetBase<InteractionMessageBean>> pageMessages(
      @Field('page') int page, @Field('size') int size);

  ///获取官方消息列表
  @POST('/api/message/listLetters')
  Future<NetBase<OfficialMessageBean>> listLetters();

  ///阅读信件
  @POST('/api/message/readLetter')
  Future<NetBase<ReadLetterBean>> readLetter(@Field('letterId') int letterId);

  ///获取签到数据
  @POST('/api/task/SignInfo')
  Future<NetBase<SignInfo>> requestSignInfo();

  ///获取升级奖励配置
  @POST('/api/content/levelUpConfigs')
  Future<NetBase<LevelUpBean>> levelUpConfigs();

  ///升级
  @POST('/api/mika/levelUp')
  Future<NetBase<BabyFinishResult>> levelUp();

  ///获取mika足迹列表
  @POST('/api/footstep/listMikaFootsteps')
  Future<NetBase<MikaFootstepBean>> listMikaFootsteps(
      @Field('page') int page, @Field('size') int size);

  ///获取mika故事列表
  @POST('/api/footstep/ListMikaTales')
  Future<NetBase<MikaTalesBean>> ListMikaTales(
      @Field('page') int page, @Field('size') int size);

  ///完成mika足迹
  @POST('/api/footstep/finishFootstep')
  Future<NetBase<FinishFootstepToTaleBean>> finishFootstep(
      @Field('footstepId') int footstepId);

  ///完成mika故事
  @POST('/api/footstep/finishTale')
  Future<NetBase<FinishFootstepToTaleBean>> finishTale(
      @Field('taleId') int taleId);

  ///签到
  @POST('/api/task/FinishSign')
  Future<NetBase<SignResult>> dailySign();

  ///补签到
  @POST('/api/task/patchSign')
  Future<NetBase<SignResult>> patchSign(@Field('day') int day);

  ///每周满签
  @POST('/api/task/fullSign')
  Future<NetBase<SignResult>> fullSign();

  ///签订契约
  @POST('/api/mika/signContract')
  Future<NetBase<SignContractResult>> signContract();

  ///签订契约开始时间
  @POST('/api/mika/startSign')
  Future<NetBase<HatchBean>> startSign();

  ///获取服务器时间
  @POST('/api/common/time')
  Future<NetBase<String>> time();

  ///获取对方的mika额外信息
  @POST('/api/mika/getOtherExtData')
  Future<NetBase<UserExtraBean>> getOtherExtData();

  ///获取我的mika额外信息
  @POST('/api/mika/getMyExtData')
  Future<NetBase<UserExtraBean>> getMyExtData();

  ///保存用户mika额外的信息
  @POST('/api/mika/saveExtData')
  Future<NetBase<String>> saveExtData(@Field('data') Map<String, dynamic> data);

  ///获取新足迹列表（时光机）
  @POST('/api/footstep/newFootsteps')
  Future<NetBase<NewFootstepBean>> newFootsteps();

  ///提醒内容详情
  @POST('/api/message/remindMessage')
  Future<NetBase<MessageBean>> remindMessage();

  ///获取新故事列表（时光机）
  @POST('/api/footstep/newMikaTales')
  Future<NetBase<NewTaleBean>> newMikaTales();

  ///获取互动游戏详情（看图猜成语、最强大脑）
  /// riddle：看图猜成语
  /// teaser：最强大脑
  @POST('/api/Interaction/GetGuessTitleDetail')
  Future<NetBase<GameBean>> getGuessTitleDetail(@Field('type') String type);

  ///新版获取互动游戏详情（看图猜成语、最强大脑、脑力挑战、梗图挑战）
  /// riddle：看图猜成语
  /// teaser：最强大脑
  /// brain：脑力挑战
  /// stalk：梗图挑战
  @POST('/api/guess/getGuessQuestion')
  Future<NetBase<GameBean>> getGuessQuestion(
      @Field('type') String type, @Field('easy') bool? easy);

  ///猫meme小剧场互动游戏详情
  @POST('/api/guess/getMemeQuestion')
  Future<NetBase<MemeQuestionBean>> getMemeQuestion();

  ///破壳
  @POST('/api/mika/hatch')
  Future<NetBase<SignContractResult>> hatch();

  ///破壳
  @POST('/api/task/ListHatchTasks')
  Future<NetBase<BabyTaskBean>> listHatchTasks();

  ///完成孵化任务
  @POST('/api/task/FinisHatchTask')
  Future<NetBase<HatchBean>> finisHatchTask(@Field('taskId') int taskId);

  ///完成看广告
  @POST('/api/mika/completeAd')
  Future<NetBase<String?>> completeAd(
      @Field('adid') String adid, @Field('desc') String desc);

  ///孵化完成到幼儿期
  @POST('/api/mika/startLevel')
  Future<NetBase<BabyFinishResult>> startLevel();

  ///获取互动事件
  @POST('/api/Interaction/GetInteraction')
  Future<NetBase<InteractionBean>> getInteraction(
      {@Field('seconds') int seconds = 0, @Field('angry') bool angry = false});

  ///获取新互动事件
  @POST('/api/action/getAction')
  Future<NetBase<NewInteraction>> getNewInteraction();

  ///完成新互动事件
  @POST('/api/action/finishAction')
  Future<NetBase<NewInteraction>> finishNewInteraction(
      {@Field('itemId') int itemId = 0,
      @Field('isSuccess') bool isSuccess = false});

  ///暂停新互动事件
  @POST('/api/action/pauseAction')
  Future<NetBase<NewInteraction?>> pauseNewInteraction(
      {@Field('itemId') int itemId = 0});

  ///小鱼干详情列表
  @POST('/api/mika/pageFishItems')
  Future<NetBase<FishStore>> pageFishItems(@Field('page') int page,
      {@Field('size') int size = 10});

  ///钻石详情列表
  @POST('/api/mika/pageStoneItems')
  Future<NetBase<StoneStoreBean>> pageStoneItems(@Field('page') int page,
      {@Field('size') int size = 10});

  ///兑换
  @POST('/api/mika/exchangeRedemptionCode')
  Future<NetBase<ExchangeBean>> exchangeRedemptionCode(
      @Field('code') String code);

  ///隐藏指定id消息（信件-互动消息）
  @POST('/api/message/hideMessage')
  Future<NetBase<dynamic>> hideMessage(@Field('messageId') String messageId);

  ///隐藏所有消息（信件-互动消息）
  @POST('/api/message/hideAllMessage')
  Future<NetBase<dynamic>> hideAllMessage();

  ///是否有新的问答和点滴、信件
  @POST('/api/message/getRedHot')
  Future<NetBase<RedHotData>> getRedHot();

  ///已读消息
  @POST('/api/question/readQuestion')
  Future<NetBase<dynamic>> readQuestion();

  ///隐藏分类消息
  /*@POST('/api/message/hideTypeMessage')
  Future<NetBase<String>> hideTypeMessage(@Field('type') String type);*/

  ///获取双方贡献值
  @POST('/api/mika/listUserMika')
  Future<NetBase<CcontributeBean>> getContribute();

  ///给零花钱
  @POST('/api/mika/pinMoney')
  Future<NetBase<dynamic>> pinMoney(@Field('pin') int pin);

  ///记录用户答题记录（猜猜猜）
  @POST('/api/Interaction/answerGuessQuestion')
  Future<NetBase<dynamic>> answerGuessQuestion(
      @Field('guessQuestionId') int guessQuestionId,
      @Field('answer') String answer);

  ///新版记录用户答题记录
  @POST('/api/guess/answerGuessQuestion')
  Future<NetBase<dynamic>> answerGuessQuestionNew(
      @Field('questionId') int questionId, @Field('answer') String answer);

  ///猫meme小剧场答题
  @POST('/api/guess/answerMemeQuestion')
  Future<NetBase<dynamic>> answerMemeQuestion(
      @Field('questionId') int questionId, @Field('isSuccess') bool isSuccess);

  ///完成互动事件
  @POST('/api/Interaction/FinishInteraction')
  Future<NetBase<dynamic>> finishInteraction(
      @Field('userInteractionItemId') int userInteractionItemId,
      @Field('guessId') int? guessId);

  ///全局配置
  @POST('/api/Common/config')
  Future<NetBase<GlobalConfig>> globalConfig();

  ///解锁房间
  @POST('/api/mika/buyRoom')
  Future<NetBase<BeyRoom>> buyRoom();

  ///版本更新
  @POST('/api/common/update')
  Future<NetBase<VersionUpBean?>> versionUpdate();

  ///发生事件
  @POST('/api/mika/occur')
  Future<NetBase<String?>> occur(
    @Field('event') String event,
  );

  ///发生事件
  @POST('/api/mika/addYoke')
  Future<NetBase<String?>> testAddYoke();

  ///根据id获取足迹详情
  @POST('/api/footstep/getFootstepById')
  Future<NetBase<MikaFootstepItems?>> getFootstepById(@Field('id') int id);

  ///离线收益
  @POST('/api/task/getOnlineInfo')
  Future<NetBase<OfflineTimeResult?>> offlineTime();

  ///获取离线收益
  @POST('/api/task/takeOnlineAward')
  Future<NetBase<OfflineTakeResult?>> offlineTake(
      @Field('needDouble') bool needDouble);

  ///修改称呼
  @POST('/api/mika/updateCallName')
  Future<NetBase<String?>> updateCallName(
      @Field('name') String? name,
      @Field('otherName') String? otherName,
      @Field('mikaName') String? mikaName);

  ///获取双方mika信息
  @POST('/api/mika/listUserMika')
  Future<NetBase<MutualMikaBean?>> listUserMika();

  ///获取默契首页数据
  @POST('/api/tacitQuestion/bothTacitData')
  Future<NetBase<TacitMainBean>> geTacitData();

  ///获取你演我猜列表
  @POST('/api/tacitQuestion/listMikaTacitPerform')
  Future<NetBase<TacitPerformBean>> listMikaTacitPerform(
      @Field('page') int page, @Field('size') int size);

  ///获取你画我猜列表
  @POST('/api/tacitQuestion/listMikaTacitPicture')
  Future<NetBase<TacitPictureBean?>> listMikaTacitPicture(
      @Field('page') int page, @Field('size') int size);

  ///获取你说我猜列表
  @POST('/api/tacitQuestion/listMikaTacitAudio')
  Future<NetBase<TacitAudioBean>> listMikaTacitAudio(
      @Field('page') int page, @Field('size') int size);

  ///获取你说我猜题目
  @POST('/api/tacitQuestion/randomTacitAudio')
  Future<NetBase<SayAndGuessResult>> randomTacitAudio();

  ///获取你说我猜确认出题
  ///@param audio 语音的base64
  @POST('/api/tacitQuestion/confirmTacitAudio')
  Future<NetBase<SayAndGuessConfirm>> confirmTacitAudio(
      @Field('questionId') int page, @Field('audio') String audio);

  ///获取你说我猜详情
  @POST('/api/tacitQuestion/tacitAudioDetail')
  Future<NetBase<TacitAudioItem>> tacitAudioDetail(@Field('id') int id);

  ///获取你说我猜答题
  @POST('/api/tacitQuestion/answerTacitAudio')
  Future<NetBase<SayAndGuessAnswerResult>> answerTacitAudio(
      @Field('tacitAudioId') int tacitAudioId, @Field('answer') String answer);

  ///获取你演我猜题目列表
  @POST('/api/tacitQuestion/randomTacitPerform')
  Future<NetBase<ActWordListData?>> actWordList(@Field('count') int count);

  ///你演我猜确认出题
  @POST('/api/tacitQuestion/confirmTacitPerform')
  Future<NetBase<ActConfirmData?>> actConfirm(
      @Field('question') String question,
      {@Field('questionId') int? questionId});

  ///获取你画我猜问题
  @POST('/api/tacitQuestion/randomTacitPicture')
  Future<NetBase<PictureQuestionBean>> randomTacitPicture(
      @Field('count') int count);

  ///你画我猜出题确认提交
  @POST('/api/tacitQuestion/confirmTacitPictures')
  Future<NetBase<String?>> confirmTacitPictures(
      @Body() PictureQuestionSetBean pictureQuestionSetBean);

  ///获取你画我猜详情
  @POST('/api/tacitQuestion/tacitPictureDetail')
  Future<NetBase<TacitPictureDetailBean>> tacitPictureDetail(
      @Field('id') int id);

  ///你演我猜答题
  @POST('/api/tacitQuestion/answerTacitPerform')
  Future<NetBase<ActAnswerData>> actAnswer(
      @Field('tacitPerformId') int id, @Field('answer') String answer);

  ///你演我猜详情结果
  @POST('/api/tacitQuestion/tacitPerformDetail')
  Future<NetBase<ActAnswerDetailResult>> tacitPerformDetail(
      @Field('id') int id);

  ///你画我猜答题提交
  @POST('/api/tacitQuestion/answerTacitPicture')
  Future<NetBase<TacitPictureAnswerBean?>> answerTacitPicture(
      @Body() PictureQuestionSubmitBean pictureQuestionSubmitBean);

  ///你画我猜获取mika提示
  @POST('/api/tacitQuestion/getTacitPictureMikaTip')
  Future<NetBase<TacitPictureHintBean>> getTacitPictureMikaTip(
      @Field('id') int id);

  ///你演我猜聊天详情
  @POST('/api/tacitQuestion/tacitPerformChatDetail')
  Future<NetBase<ActChatList?>> tacitPerformChatDetail(
    @Field('id') int id,
    @Field('timeStamp') int time,
    @Field('count') int count,
  );

  ///你说我猜聊天详情
  @POST('/api/tacitQuestion/tacitAudioChatDetail')
  Future<NetBase<SayAndGuessChatList?>> tacitAudioChatDetail(
    @Field('id') int id,
    @Field('timeStamp') int time,
    @Field('count') int count,
  );

  ///获取替换文案中的称呼
  @POST('/api/mika/getFormatCallName')
  Future<NetBase<TestMap>> getFormatCallName();

  ///获取当前的毒药聊天室
  @POST('/api/poison/getPoison')
  Future<NetBase<WitchPoisonResult>> getPoison();

  ///结束女巫毒药聊天室
  @POST('/api/poison/stop')
  Future<NetBase<String?>> poisonStop(
    @Field('roomId') String roomId,
  );

  ///mi圈列表
  @POST('/api/moment/listMoments')
  Future<NetBase<MiCircleListData>> listMoments();

  ///最新的mi圈
  @POST('/api/moment/topMoment')
  Future<NetBase<CircleItems>> topMoment();

  ///mi圈历史详情
  @POST('/api/moment/momentDetail')
  Future<NetBase<CircleItems>> momentDetail(
    @Field('id') int id,
  );

  ///完成mi圈
  @POST('/api/moment/finish')
  Future<NetBase<dynamic>> finishMoment(
    @Field('id') int id,
  );

  ///安利活动列表
  @POST('/api/promotion/listAmway')
  Future<NetBase<AmwayListBean>> listAmway();

  ///安利活动提交审核
  @POST('/api/promotion/submitReview')
  Future<NetBase<dynamic>> submitReview(
    @Field('platform') String platform,
    @Field('url') String url,
    @Field('img') String img,
    @Field('workImg') String? workImg,
    @Field('taskId') int taskId,
  );

  ///安利活动领取奖励
  @POST('/api/promotion/takeAmwayTaskReward')
  Future<NetBase<CompleteTaskBean>> takeAmwayTaskReward(
      @Field('taskId') int taskId);

  ///安利活动关注完成
  @POST('/api/promotion/finishFollow')
  Future<NetBase<dynamic>> finishFollow(@Field('taskId') int taskId);

  ///获取头像列表
  @POST('/api/user/listHeads')
  Future<NetBase<HeadListBean>> listHeads();

  ///修改头像-官方
  @POST('/api/user/updateHead')
  Future<NetBase<dynamic>> updateHead(@Field('head') String head);

  ///修改头像-自定义
  @POST('/api/user/updateCustomHead')
  Future<NetBase<UpdateCustomHeadBean>> updateCustomHead(
      @Field('img') String img);

  ///mika节日（获取满周、满月）
  @POST('/api/festival/listFestivals')
  Future<NetBase<MikaFestivalsBean>> listFestivals();

  ///mika历史随机足迹
  @POST('/api/footstep/listMikaFootstepByTime')
  Future<NetBase<MikaFootstepByTimeBean>> listMikaFootstepByTime(
      @Field('time') int time);

  ///完成查看节日
  @POST('/api/festival/finish')
  Future<NetBase<FestivalFinishBean>> festivalFinish(@Field('id') int id);

  ///开始阅后即焚
  @POST('/api/mika/startAutoDestroy')
  Future<NetBase<AutoDestroyResult>> startAutoDestroy();

  ///关闭阅后即焚
  @POST('/api/mika/endAutoDestroy')
  Future<NetBase<AutoDestroyResult>> endAutoDestroy();

  ///快速孵化
  ///@param payWay 支付方式：WECHAT/ALIPAY/APPLE
  @POST('/api/order/createHatchOrder')
  Future<NetBase<PayOrderData>> createHatchOrder(
      @Field('payWay') String payWay,
      @Field('TaProps') String TaProps,
      @Field('TaEventProps') String TaEventProps);

  ///恢复数据订单
  ///@param payWay 支付方式：WECHAT/ALIPAY/APPLE
  @POST('/api/order/createRestoreOrder')
  Future<NetBase<PayOrderData>> createRestoreOrder(
      @Field('payWay') String payWay,
      @Field('mikaNo') String mikaNo,
      @Field('TaProps') String TaProps,
      @Field('TaEventProps') String TaEventProps);

  ///钻石充值
  ///@param payWay 支付方式：WECHAT/ALIPAY/APPLE
  ///@param productId 商品id
  ///@param source 渠道来源
  @POST('/api/order/createStoneOrder')
  Future<NetBase<PayOrderData>> createStoneOrder(
      @Field('payWay') String payWay,
      @Field('productId') String productId,
      @Field('source') String source,
      @Field('TaProps') String TaProps,
      @Field('TaEventProps') String TaEventProps);

  ///月卡充值
  ///@param payWay 支付方式：WECHAT/ALIPAY/APPLE
  ///@param productId 商品id
  ///@param source 渠道来源
  @POST('/api/order/createVipOrder')
  Future<NetBase<PayOrderData>> createVipOrder(
      @Field('payWay') String payWay,
      @Field('productId') String productId,
      @Field('source') String source,
      @Field('TaProps') String TaProps,
      @Field('TaEventProps') String TaEventProps);

  ///主题活动充值
  ///@param payWay 支付方式：WECHAT/ALIPAY/APPLE
  ///@param productId 商品id
  ///@param source 渠道来源
  @POST('/api/order/createThemeOrder')
  Future<NetBase<PayOrderData>> createThemeOrder(
      @Field('payWay') String payWay,
      @Field('themeActivityGoodId') String themeActivityGoodId,
      @Field('source') String source,
      @Field('TaProps') String TaProps,
      @Field('TaEventProps') String TaEventProps);

  ///心意奖励充值
  ///@param payWay 支付方式：WECHAT/ALIPAY/APPLE
  ///@param productId 商品id
  ///@param source 渠道来源
  @POST('/api/order/createRegardOrder')
  Future<NetBase<PayOrderData>> createRegardOrder(
      @Field('payWay') String payWay,
      @Field('regardActivityGoodId') int regardActivityGoodId,
      @Field('TaProps') String TaProps,
      @Field('TaEventProps') String TaEventProps,
      {@Field('source') String source = "心意奖励"});

  ///获取订单状态
  @POST('/api/order/orderStatus')
  Future<NetBase<OrderStatusData>> orderStatus(
    @Field('orderId') String orderId,
  );

  ///苹果支付成功（恢复购买也用这个）
  @POST('/api/order/appleSuccess')
  Future<NetBase<String?>> appleSuccess(
    @Field('transactionId') String transactionId,
  );

  ///背包列表
  @POST('/api/user/listBackpack')
  Future<NetBase<PackageResult?>> listBackpack();

  ///图鉴列表
  @POST('/api/content/listIllustration')
  Future<NetBase<LllustratedBean>> listIllustration();

  ///图鉴详情
  @POST('/api/content/illustrationDetail')
  Future<NetBase<LllustratedDetailsBean>> illustrationDetail(
      @Field('id') int id);

  ///领取图鉴奖励
  @POST('/api/content/takeIllustrationAward')
  Future<NetBase<LllustratedAwardBean>> takeIllustrationAward(
      @Field('id') int id);

  ///获取钻石兑换鱼干配置
  @POST('/api/stone/listFishGoods')
  Future<NetBase<DiamondToFishBean>> listFishGoods();

  ///钻石兑换鱼干
  @POST('/api/stone/exchangeFishGood')
  Future<NetBase<ExchangeFishGoodBean>> exchangeFishGood(@Field('id') int id);

  ///获取商店-钻石，转盘配置列表
  @POST('/api/stone/getRoulette')
  Future<NetBase<DiamondRouletteBean>> getRoulette();

  ///获取商店-钻石，抽奖
  @POST('/api/stone/rouletteLottery')
  Future<NetBase<RouletteLotteryBean>> rouletteLottery(
      @Field('isFree') bool isFree,
      @Field('adid') String? adid,
      @Field('ecpm') double? ecpm,
      @Field('data') String? data);

  ///获取商店-钻石，购买钻石配置
  @POST('/api/stone/listStoneGoods')
  Future<NetBase<DiamondPageBuyBean>> listStoneGoods();

  ///转盘清单列表
  @POST('/api/content/listTodoItems')
  Future<NetBase<PhoneRoundConfig>> listTodoItems();

  ///领取钻石配置的免费小鱼干
  @POST('/api/stone/takeStoneGood')
  Future<NetBase<TakeStoneGoodBean>> takeStoneGood(
      @Field('productId') String productId);

  ///获取商店-图纸列表
  @POST('/api/themeActivity/currentActivityGoods')
  Future<NetBase<CurrentActivityGoodBean>> currentActivityGoods();

  ///免费领取主题活动礼包
  @POST('/api/themeActivity/takeGood')
  Future<NetBase<TakeGoodBean>> takeGood(@Field('goodId') int goodId);

  ///参赛
  @POST('/api/themeActivity/join')
  Future<NetBase<ThemeActivityJoinResult>> themeActivityJoin(
      @Field('activityId') int activityId,
      @Field('img') String img,
      @Field('decoration') String decoration);

  ///获取商店-月卡配置
  @POST('/api/order/listVipGoods')
  Future<NetBase<ListVipGoodBean>> listVipGoods();

  ///检查图片是否违规
  @POST('/api/mika/checkImg')
  Future<NetBase<ImageCheckResult>> checkImg(
    @Field('img') String img,
  );

  ///解锁装修方案
  @POST('/api/Furniture/unlockScheme')
  Future<NetBase<SpendFishBean>> unlockScheme(@Field('id') int id);

  ///装修方案列表
  @POST('/api/Furniture/listScheme')
  Future<NetBase<DecorationListData>> listScheme();

  ///完成所有任务
  @POST('/api/task/completeAllTask')
  Future<NetBase<CompleteTaskBean>> completeAllTask();

  ///保存装修方案
  @POST('/api/Furniture/saveScheme')
  Future<NetBase<String?>> saveScheme(
      @Field('id') int id, @Field('decorations') String decorations);

  ///修改装修方案名称
  @POST('/api/Furniture/updateSchemeName')
  Future<NetBase<String?>> updateSchemeName(
      @Field('id') int id, @Field('name') String name);

  ///获取心意列表
  @POST('/api/regardActivity/listRegardActivities')
  Future<NetBase<RegardActivitieBean>> listRegardActivities();

  ///免费领取心意
  @POST('/api/regardActivity/takeRegardActivityAward')
  Future<NetBase<TakeRegardActivityAwardBean>> takeRegardActivityAward(
      @Field('id') int id);

  ///领取月卡奖励
  @POST('/api/order/takeVipDailyAward')
  Future<NetBase<TakeVipDailyAwardBean>> takeVipDailyAward(
      @Field('type') String type);

  ///获取当前主题活动（周赛）
  @POST('/api/themeActivity/currentActivity')
  Future<NetBase<CurrentActivityBean>> currentActivity();

  ///获取图纸工坊详情
  @POST('/api/themeActivity/designDetail')
  Future<NetBase<DesignDetailBean>> designDetail(
      @Field('activityId') int activityId);

  ///获取主题周赛详情
  @POST('/api/themeActivity/joinDetail')
  Future<NetBase<JoinDetailBean>> joinDetail(
      @Field('activityId') int activityId);

  ///获取人气投票详情
  @POST('/api/themeActivity/voteDetail')
  Future<NetBase<VoteDetailBean>> voteDetail(
      @Field('activityId') int activityId);

  ///图纸工坊-免费制作
  @POST('/api/themeActivity/freeMake')
  Future<NetBase<DesignMakeBean>> freeMake(@Field('activityId') int activityId);

  ///图纸工坊-付费制作
  @POST('/api/themeActivity/make')
  Future<NetBase<DesignMakeBean>> make(
      @Field('activityId') int activityId, @Field('count') int count);

  ///兑换图纸
  @POST('/api/themeActivity/exchange')
  Future<NetBase<ExchangeBblueprintBean>> exchange(
      @Field('activityId') int activityId, @Field('coupon') int coupon);

  ///兑换图纸
  @POST('/api/themeActivity/listUserItems')
  Future<NetBase<MakeListBean>> makeList(@Field('activityId') int activityId,
      @Field('page') int page, @Field('size') int size);

  ///全部图纸
  @POST('/api/themeActivity/listAllFurniture')
  Future<NetBase<AllFurnitureBean>> listAllFurniture(
      @Field('activityId') int activityId);

  ///周赛奖励
  @POST('/api/themeActivity/listAwards')
  Future<NetBase<ListAwardBean>> listAwards(
      @Field('activityId') int activityId);

  ///领取周赛奖励
  @POST('/api/themeActivity/takeJoinAward')
  Future<NetBase<TakeJoinAwardBean>> takeJoinAward(
      @Field('activityId') int activityId);

  ///我的参赛
  @POST('/api/themeActivity/listMyJoinActivities')
  Future<NetBase<CompetitionEntryBean>> listMyJoinActivities(
      @Field('page') int page, @Field('size') int size);

  ///历史第一名
  @POST('/api/themeActivity/listChampions')
  Future<NetBase<CompetitionEntryBean>> listChampions(
      @Field('page') int page, @Field('size') int size);

  ///获取随机作品
  @POST('/api/themeActivity/listWorks')
  Future<NetBase<ListWorkBean>> listWorks(@Field('activityId') int activityId);

  ///获取随机作品
  @POST('/api/themeActivity/vote')
  Future<NetBase<Vote_user>> vote(@Field('workId') int workId);

  ///获取随机作品
  @POST('/api/themeActivity/takeVotedAward')
  Future<NetBase<TakeVotedAwardBean>> takeVotedAward(
      @Field('activityId') int activityId, @Field('awardId') int awardId);

  ///礼包消息列表
  @POST('/api/message/pagePackMessages')
  Future<NetBase<PagePackMessagesBean>> pagePackMessages(
      @Field('page') int page, @Field('size') int size);

  ///阅读礼包消息
  @POST('/api/message/readPackMessage')
  Future<NetBase<ReadPackMessageBean>> readPackMessage(
      @Field('messageId') int messageId);

  ///获取绝交证
  @POST('/api/User/getBreakOffInfo')
  Future<NetBase<BreakOffInfo>> getBreakOffInfo();
}
