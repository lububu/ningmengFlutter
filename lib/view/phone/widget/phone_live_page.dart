import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/user/user_center.dart';

import '../../../utils/utils.dart';
import '../logic.dart';

class PhoneLivePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return PhoneLivePageState();
  }
}

class PhoneLivePageState extends State<PhoneLivePage>
    with SingleTickerProviderStateMixin {
  final PhoneLogic logic = Get.find<PhoneLogic>();
  final GlobalKey<AnimatedListState> _listKey = GlobalKey();
  final List<String> allHead = [
    "phone_live_head_1.webp",
    "phone_live_head_2.webp",
    "phone_live_head_3.webp",
    "phone_live_head_4.webp",
    "phone_live_head_5.webp",
    "phone_live_head_6.webp",
    "phone_live_head_7.webp",
    "phone_live_head_8.webp",
    "phone_live_head_9.webp",
    "phone_live_head_10.webp",
    "phone_live_head_11.webp",
    "phone_live_head_12.webp",
    "phone_live_head_13.webp",
    "phone_live_head_14.webp",
  ];

  final babyComment = [
    "游客1204：为Mika点赞了",
    "隔岸观火鸡面：主包只吃不说话吗",
    "系美女没得错：这么可爱的主包，河南拔智齿！",
    "你是不是油猫饼：吃的什么呀",
    "梨涡远点：打赏小鱼干×9",
    "来根烤肠：吃得好香，给我看馋了",
    "cczz：打赏小鱼干×2",
    "momo：这个上链接吗？我想要啊啊啊啊",
    "多肉葡萄：为Mika点赞了",
    "虾仁不眨眼：扒饭声太治愈了！",
    "Kitty：热量多少？大晚上的不敢看",
    "小狗也哭泣：这好吃吗主包",
    "长安：是没见过的新人欸",
    "帅帅的反派：手中的沙拉突然不香了",
    "black名單：纯沉浸式啊",
    "小猫不流泪：打赏小鱼干×3",
    "永远：分享了直播间",
    "睡眠羊：哎哟宝宝太萌了",
    "美少女壮士：我怎么才刷到怎么可爱的吃播主包啊",
    "皮蛋solo粥：主包怎么看着像饿了三天三夜",
  ];
  final babyComment_1 = [
    "希达luck：跟着念会变有钱吗",
    "爱吃兔为Mika点赞了",
    "chic石头：这也太萌了",
    "momo：宝宝喜欢什么样子的麻袋呀",
    "太妃熊打赏小鱼干×2",
    "月儿：跟姨姨回家吧桀桀桀",
    "王小妖：为啥有种催眠的效果zzz",
    "忘忘分享了直播间",
    "无糖去冰：这个世界就该被这样的萌物统治",
    "Kk：咱别为难自己了",
    "zdkzly为Mika点赞了",
    "真理：加油啊主包！",
    "狗塑忠实爱好者：就喜欢看点这种节目",
    "太妃熊打赏小鱼干×1",
    "半吨桃：怎么小小年纪就出来赚钱了",
    "睡不够：叽里咕噜说什么呢，我亲亲",
    "江户川将军：还有这种主包呢？",
    "游客9958：主包俺要许愿变有钱",
    "别闹了打赏小鱼干×2",
    "arie：有没有组团把主包拐走的",
  ];
  final babyComment_2 = [
    "纯粹好难：我要是没看错，主包的话筒都拿反了",
    "叭叭叭叭个啥：没事嘟没事嘟我是溺爱党...",
    "煎bingo子：小小年纪就出来卖艺了（抹泪）",
    "AAA雪糕批发为Mika点赞了",
    "游客2043打赏小鱼干×2",
    "苍樱拍子：这么与众不同，关注了~",
    "绿鲤鱼与驴：宝宝你的调是不是迷了路",
    "我失棉了：这才是真正的音乐！",
    "犯闲蛋挞：终于蹲到宝宝直播啦",
    "猫绒围巾：宝宝其实你想跟我回家对吧",
    "分你一块苹果吧分享了直播间",
    "纯真记忆消散：主包完全沉浸在自己的艺术里了",
    "喧：有没有转赛道做颜值主包的想法啊",
    "等边直角三角形打赏小鱼干×2",
    "花腻：好听炸了66666",
    "我爱我家为Mika点赞了",
    "电烤大菠萝：多少小鱼干能点歌？",
    "鱼皮饺大王万岁：主包要颜值有颜值，要歌声有颜值",
    "木鱼日打赏小鱼干×4",
    "土豆土豆破忒头：词错了！快看提词器！",
  ];
  final boyComment = [
    "alive：分享了直播间",
    "过一天算一天：腮帮鼓成了仓鼠！截图了！",
    "亦山亦境：今天吃的什么呀",
    "猫猫可颂：酱汁满脸，主播变花猫了",
    "潇湘空白格：打赏小鱼干×9",
    "不惹春：默默点了外卖",
    "墨魇：主包这状态看上去专业了不少",
    "可颂草莓挞：我怎么看个直播也遇到养成系？！",
    "岁桉：无奖竞猜，主包什么时候吃完",
    "凤翎羽爱泡面：为Mika点赞了",
    "寻：给我喂一口吧就当喂鸡了勾勾哒勾勾哒",
    "我不吃橘子：看着超有食欲的！",
    "泡芙鸭鸭：天，Mika吃得也太香了",
    "自律海绵：幸好我也在吃，不然就被馋到了",
    "赚大钱的垫肩飞鱼：打赏小鱼干×3",
    "嗜不辣的人：减肥人准时到",
    "易墨：这看着也太香了吧！屏幕都快被我舔穿了",
    "哭泣鱼丸：这玩意儿我好像还没吃过",
    "芭芭拉叭叭：我的减脂餐不香了",
    "鱼骨鱼：话不多说，快炫我嘴里",
  ];
  final boyComment_1 = [
    "半碗汤圆：所有人给这个萌萌的宝宝点关注！",
    "巍巍打赏小鱼干×3",
    "该吃饭了：感觉我被净化了",
    "无敌噗噗：这小鼻嘎搁哪儿学的这个",
    "withmay为Mika点赞了",
    "诗逸：这是可以播的吗",
    "小丸汁：我的失眠都要被治好了",
    "再见亿面：主包也有这样文静的一面啊",
    "金鱼不吐泡泡分享了直播间",
    "凉皮放糖：主包主包有没有人说过你很萌",
    "小林康娜：一本正经的样子看着还是很可爱",
    "ovo：主包你家里人知道你是主包吗",
    "毛米统治全人类打赏小鱼干×1",
    "豆花饭：看到宝宝开播我就速速赶到！",
    "柠檬糖心：我真得关注你了",
    "吃饱了睡：又发现宝藏主播了~",
    "不爱喝水星人为Mika点赞了",
    "吃饭时不饿：终于找到这种安静的直播间了",
    "sasa：这么专业吗，厉害了",
    "一朵奶油茉莉打赏小鱼干×1",
  ];
  final boyComment_2 = [
    "想放假：唢呐一起，我汗毛都立起来了，太牛了！",
    "AAA 民俗乐器为 Mika 点亮了粉丝灯牌",
    "旅行博主 5656 打赏小鱼干 ×2",
    "哈哈大王：小小的Mika竟然有这才艺，佩服佩服",
    "老街坊：这唢呐，吹得我 “瞳孔地震”，主包你是懂艺术的！",
    "飞鸟与鱼：宝宝吹唢呐的表情好专注！",
    "我丢伞了：唢呐一奏，震撼全场！主包最牛！",
    "摸鱼专家给Mika送了一个嘉年华",
    "碳烤小地瓜：多少小鱼干能点首唢呐版流行歌？",
    "氧气收藏家：主包吹唢呐好有感染力，很难不爱啊",
    "哎：端着茶杯，就为了听主包吹唢呐～",
    "等腰钝角三角形打赏小鱼干 ×200",
    "云朵：主包吹唢呐，我能一直听下去！",
    "我家宝贝为 Mika 点赞了",
    "不想上班：想把主包的唢呐旋律刻进 DNA！",
    "豆皮卷大王无敌：主包来一首唢呐版孤勇者行不",
    "核桃打赏小鱼干 ×4",
    "红豆红豆超好吃：唢呐吹得太惊艳了，宝藏主包！",
    "天性不爱笑：这唢呐绝绝子啊，听得我鸡皮疙瘩掉一地！",
    "隔壁老王分享了直播间",
  ];
  final teenagerComment = [
    "想睡不着觉：这全都是主包要吃的吗？？",
    "坨坨年年：打赏小鱼干×8",
    "姜至：都给我吃的话我会是多么开朗的一个小女孩",
    "星星：宝宝我来噜",
    "一个奇怪的名字：分享了直播间",
    "我说我很烦：Mika你也是火了竟然有人说你假吃",
    "小哈利：他们对主包的胃口有什么误解吗",
    "故里未逢春：给主播留点面子吧",
    "子璇：别这样我真饿了",
    "是拾柒鸭_：已经张嘴了，给我吃亿口吧",
    "攸宁：呜呜呜馋死了",
    "玉米气泡水：主包下次可以吃爆辣火鸡面吗",
    "oTuTo：宝宝好像胖了点",
    "鲱鱼罐头拌榴莲：打赏小鱼干×4",
    "胖胖和点点：好久没看感觉更萌了",
    "Yee：终于等到你还好我没放弃",
    "薯条届大姐头：我为什么这个时间刷到啊啊啊啊",
    "暴雨呀：宝宝慢点吃哦，吃太烫会对食道不好",
    "bob：为Mika点赞了",
    "梦幻草莓熊：我命令你全部给我吃！",
  ];
  final teenagerComment_1 = [
    "全网最腼腆：主包的木鱼能不能推推链接",
    "熬夜秃头大使为Mika点赞了",
    "vv：放下那个主包让我来敲",
    "豆泥小汤包打赏小鱼干×2",
    "昆cello：敲得好有节奏，强迫症爽了",
    "嘎嘣脆：主包换赛道了吗",
    "一直很安静：助眠效果绝佳，爱了~",
    "碎碎碎念：这姿势一看就知道是专业的",
    "蟹粉小笼包打赏小鱼干×2",
    "小芒：走过路过给这个萌萌主包点点关注啊",
    "Tina：跟着主播敲会不会增加功德",
    "一颗柚子：主包真就一句话不说啊",
    "汤小圆分享了直播间",
    "果蝠绒：包的，纯沉浸式",
    "温和的开水：宝宝！今天也炒鸡可爱！！",
    "K总麻麻：主包还有怎么文静的一面呢",
    "Qiuii为Mika点赞了",
    "Q：看到宝宝我头不痛了腰不酸了，整个人状态倍儿好",
    "是我小周周：咦？我没走错频道吧",
    "对二要不起打赏小鱼干×1",
  ];
  final teenagerComment_2 = [
    "鸡米鸡米：妈妈我吃到了细糠",
    "神奇榨汁机为Mika点赞了",
    "莉莉安：主播什么时候开始学的二胡啊",
    "核磁鹅翅：可以点歌吗主播",
    "薄荷气泡水：多才多艺的小Mika",
    "已注销分享了直播间",
    "游客604：雅~",
    "糊涂图：二胡拉的《诀别书》呜呜呜呜呜呜",
    "Oooc：喜欢Mika的家人们可以点点关注哦",
    "春日纪念：本人受到了高雅艺术的熏陶",
    "进化睡眠打赏小鱼干×50",
    "树懒懒懒：年纪到了就开始喜欢这种音乐",
    "忧郁小薯条：千斤压不住你的秀！",
    "乌冬面加盐：煮波能不能收学生啊",
    "大大怪将军关注了主播",
    "Eva：外行人不懂，只一味点赞",
    "嬷嬷为Mika点赞了",
    "莫比乌斯拉面：我竟然刷到这么厉害的主播吗",
    "一拳打爆地平线：我要在这个直播间住下",
    "夏为Mika点赞了",
  ];
  final youthComment = [
    "隋杞：主包吃得好香，眼泪不争气地从嘴角流了下来",
    "玛玛哈哈：刚来，今天吃什么？",
    "咔塔咔叽：你们说我要不要爬起来吃东西",
    "鱼：不是我说，这个我是真想吃啊",
    "脆许饼：一天不看Mika吃播我就难受",
    "雪地里写诗：打赏小鱼干×5",
    "请编辑名字；就喜欢这种大口吃饭的",
    "焦糖烤布蕾：我看上了Mika用的餐具这对吗",
    "四野：每天看吃播以此获得饱腹感",
    "幸运多多：主包这是点的外卖还是自己做的啊",
    "求停谷教程：打赏小鱼干×2",
    "一只北极豹：宝宝现在也是大主播了",
    "小番茄了茄：分享了直播间",
    "Julie：今天是沉浸式吃播咩",
    "我觉得亭好的呀：为Mika点赞了",
    "922：减肥的我最爱看的就是mika的吃播",
    "Polaris：这ASMR太爽了",
    "一口奶棠：看宝宝吃饭就觉得好幸福啊",
    "薄荷球球冰：哈哈哈哈又给我截到新表情包了",
    "芋圆回家：打赏小鱼干×6",
  ];
  final youthComment_1 = [
    "嚣张的嚣：懂了今天又是沉浸式的一天",
    "芦：我在佛前苦苦求了前几年，终于等到开播",
    "喵小咪：嚯，今天播这个呀",
    "辰起吃早点为Mika点赞了",
    "萍水相逢：宝宝帮我许一个暴富的愿望",
    "游客7548：耶还有这种类型的直播啊",
    "一野舍打赏小鱼干×2",
    "别叫我起床：主播一般是什么时候播啊",
    "阿喵：主包真的不能是我家的宝宝吗",
    "哇哒西蛙：宝宝吃饭了吗",
    "棠困困打赏小鱼干×1",
    "小点点：主播今天能不能多播一会儿TAT",
    "绝世好哆米：主包你想跟我回家你就呼吸！",
    "wo：已经是看到宝宝就觉得安心的程度了",
    "冰美式不要美式：跟着主包虔诚拜三拜",
    "点一杯鸳鸯分享了直播间",
    "多多是个可爱多打赏小鱼干×1",
    "钱多乐：主包认真的样子太有魅力了",
    "闪光飞船不降落为Mika点赞了",
    "序信：我来了宝宝，好想你~",
  ];
  final youthComment_2 = [
    "困薯啦：这实力，速速出道！",
    "反向防守打赏小鱼干×10",
    "你右这样：宝宝个头小小，身体倒是很灵活",
    "累趴岛：啊啊啊啊啊wink啊啊啊啊",
    "暴雨梨花为Mika点赞了",
    "绵羊海兔：辛苦大家给宝宝点点赞哦",
    "每天都好困关注了主播",
    "战地玫瑰打赏小鱼干×9",
    "祈愿小羊：这真的不是爱豆吗？！",
    "脆薯饼为Mika点赞了",
    "pp：实力dancer啊这是！不输女团",
    "别乱咬人：谁能想到被一个小鼻嘎迷住了",
    "刷子：PD！我要pick这个！",
    "7：牛奶皮肤Mika，我们爱你Mika",
    "小拖把狗分享了直播间",
    "翊打赏了小鱼干×15",
    "小小yu：我关注的宝藏主播终于被人发现了",
    "豆沙麻辣烤肉为Mika点赞了",
    "凌寒花不想开：谁懂这个卡点啊",
    "MeIix：比内娱强这是可以说的吗",
  ];
  final List<String> allName = [];
  final List<String> allWord = [];
  late List<String> headList;
  late List<String> wordList;
  late List<String> nameList;
  List<int> recommendList = [0, 1];
  late String liveLottie;

  @override
  void initState() {
    super.initState();
    var currentComment = <String>[];
    final level = Get.find<UserManager>().user?.fullLevel ?? 0;
    final animationIndex = logic.state.lottieIndex.value;
    if (level == 0) {
      currentComment =
          [babyComment, babyComment_1, babyComment_2][animationIndex];
    } else if (level == 1) {
      currentComment = [boyComment, boyComment_1, boyComment_2][animationIndex];
    } else if (level == 2) {
      currentComment = [
        teenagerComment,
        teenagerComment_1,
        teenagerComment_2
      ][animationIndex];
    } else {
      currentComment =
          [youthComment, youthComment_1, youthComment_2][animationIndex];
    }
    currentComment.shuffle();
    for (var value in currentComment) {
      final data = value.split("：");
      if (data.length < 2) {
        continue;
      }
      allName.add("${data[0]} ");
      allWord.add(data[1]);
      if (allName.length >= 5) {
        break;
      }
    }

    allHead.shuffle();
    headList = allHead.sublist(0, 5).map<String>((e) {
      return assetPath(e);
    }).toList();
    nameList = allName;
    wordList = allWord;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      startAddRecommend();
    });
    String lottie;
    switch (level) {
      case 0:
        lottie = [
          "assets/lottie/live/live_0/data.json",
          "assets/lottie/live/live_0_1/data.json",
          "assets/lottie/live/live_0_2/data.json"
        ][animationIndex];
        break;
      case 1:
        lottie = [
          "assets/lottie/live/live_1/data.json",
          "assets/lottie/live/live_1_1/data.json",
          "assets/lottie/live/live_1_2/data.json"
        ][animationIndex];
        break;
      case 2:
        lottie = [
          "assets/lottie/live/live_2/data.json",
          "assets/lottie/live/live_2_1/data.json",
          "assets/lottie/live/live_2_2/data.json"
        ][animationIndex];
        break;
      case 3:
        lottie = [
          "assets/lottie/live/live_3/data.json",
          "assets/lottie/live/live_3_1/data.json",
          "assets/lottie/live/live_3_2/data.json"
        ][animationIndex];
        break;
      default:
        lottie = [
          "assets/lottie/live/live_3/data.json",
          "assets/lottie/live/live_3_1/data.json",
          "assets/lottie/live/live_3_2/data.json"
        ][animationIndex];
        break;
    }
    setState(() {
      liveLottie = lottie;
    });
  }

  startAddRecommend() {
    if (recommendList.length >= 5) {
      return;
    }

    recommendList.insert(0, recommendList.length);
    _listKey.currentState?.insertItem(0);
    Future.delayed(const Duration(milliseconds: 1000), () {
      startAddRecommend();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Positioned _buildPhoneTopicon() {
    return Positioned(
        left: 0,
        top: 25.w,
        right: 0.w,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4.w,
          children: [
            Container(
              width: 7.w,
              height: 7.w,
              decoration: BoxDecoration(
                  color: const Color(0xffEBE8E9),
                  borderRadius: BorderRadius.circular(5.w)),
            ),
            Container(
              width: 29.w,
              height: 7.w,
              decoration: BoxDecoration(
                  color: const Color(0xffEBE8E9),
                  borderRadius: BorderRadius.circular(5.w)),
            )
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      fit: StackFit.expand,
      children: [
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          right: 0,
          child: Container(
            padding: EdgeInsets.only(
                left: 19.w, right: 19.w, top: 16.w, bottom: 67.w),
            child: LottieBuilder.asset(liveLottie),
          ),
        ),
        Positioned(
            left: 26.w,
            top: 45.w,
            height: 41.w,
            child: Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(left: 43.w, right: 12.w),
              decoration: BoxDecoration(
                  color: const Color(0x4D000000),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(21.w),
                    topRight: Radius.circular(10.w),
                    bottomLeft: Radius.circular(21.w),
                    bottomRight: Radius.circular(10.w),
                  )),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5.w,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() => Text(logic.state.liveName.value,
                        style: TextStyle(
                            height: 1,
                            fontSize: 12.sp,
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700,
                            color: Colors.white))),
                    Row(
                      children: [
                        Text("3.1万在看",
                            style: TextStyle(
                                height: 1,
                                fontSize: 10.sp,
                                fontFamily: FontFamily.jcytFont,
                                fontWeight: FontWeight.w500,
                                color: Colors.white)),
                        SizedBox(
                          width: 8.w,
                        ),
                        Container(
                          width: 24.w,
                          height: 13.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: const Color(0xFFEF6363),
                              borderRadius: BorderRadius.circular(3.w)),
                          child: Text("LIVE",
                              style: TextStyle(
                                  height: 1,
                                  fontSize: 8.sp,
                                  fontFamily: FontFamily.jcytFont,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white)),
                        ),
                      ],
                    )
                  ]),
            )),
        Positioned(
            left: 26.w,
            top: 45.w,
            child: Image.asset(
              assetPath("phone_main_head.png"),
              width: 41.w,
              height: 41.w,
            )),
        Positioned(
          left: 27.w,
          bottom: 135.w,
          width: 181.w,
          child: Container(
            height: 135.w,
            alignment: Alignment.bottomLeft,
            child: AnimatedList.separated(
              key: _listKey,
              reverse: true,
              shrinkWrap: true,
              padding: EdgeInsets.all(0),
              physics: NeverScrollableScrollPhysics(),
              separatorBuilder: (BuildContext context, int index,
                      Animation<double> animation) =>
                  SizedBox(
                height: 7.w,
              ),
              initialItemCount: recommendList.length,
              itemBuilder: (BuildContext context, int index,
                      Animation<double> animation) =>
                  _buildItem(context, index, animation),
              removedSeparatorBuilder: (BuildContext context, int index,
                  Animation<double> animation) {
                return SizedBox(
                  height: 0.w,
                );
              },
            ),
          ),
        ),
        _buildPhoneTopicon()
      ],
    );
  }

  _buildItem(BuildContext context, int index, Animation<double> animation) {
    final realId = recommendList[index];

    return ScaleTransition(
      scale: animation,
      alignment: Alignment.bottomLeft,
      child: Stack(
        children: [
          IntrinsicWidth(
            child: Container(
              alignment: Alignment.centerLeft,
              height: 38.w,
              padding: EdgeInsets.only(left: 43.w, right: 12.w),
              decoration: BoxDecoration(
                  color: const Color(0x4D000000),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(21.w),
                    topRight: Radius.circular(10.w),
                    bottomLeft: Radius.circular(21.w),
                    bottomRight: Radius.circular(10.w),
                  )),
              child: RichText(
                  text: TextSpan(children: [
                TextSpan(
                    text: nameList[realId],
                    style: TextStyle(
                        height: 1,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff84ffff))),
                TextSpan(
                    text: wordList[realId],
                    style: TextStyle(
                        height: 1,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white))
              ])),
            ),
          ),
          Container(
            width: 38.w,
            height: 38.w,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.w)),
            child: Image.asset(
              fit: BoxFit.fill,
              headList[realId],
            ),
          )
        ],
      ),
    );
  }
}
