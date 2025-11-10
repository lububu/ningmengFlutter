import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/main.dart';

import '../user/user_center.dart';

/// 文案常量
class CopywritingConstant {

  var s ='${Get.find<UserManager>().rxUser.value?.gender}';
  /// 信件文案
  var mailStrs = ["小鱼干和所有家具是你们的共同财产哦~","完成Mika清单可以获取更多小鱼干~","暂时只支持查看30天的信件哦~"];

  /// 早上消息互动文案
  var messageInteractionMorningStrs = [
    "早。(这句话里虽只有短短一个字却透露出一丝帅气的从容）",
    "给你科普一下枣的种类：红枣、奶枣、蜜枣还有${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}早上好~",
    "早呀，昨晚没睡吧，一整晚都在我的梦里跑来跑去",
    "有我早安，你不孤单，good morning！",
    "早上好，醒了吗？醒了就开始想我吧，免得虚度光阴",
    "春风不度玉门关，睡醒给你说早安(ฅ>ω<*ฅ)",
    "说片面点是早安，说深刻点是新的一天更想你。",
    "早呀，醒了没？派我的脑电波给你发送了小爱心，不知你有没有接收到",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}好，${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}早，${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}就是我的宝，风不吵，雨不扰，我是一只报时鸟",
    "早安${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName} (⁎˃ᴗ˂⁎)今天也是爱你的一天",

    "你知道我为什么emo吗?因为，我e直momo地想你，想跟你说早上好呀${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}",
    "（滑铲入场）（挣狞wink）早上好呀${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}（说罢帅气撩发潇洒离场)",
    "早上好啊，这个点起床的人是未来之星，是城市之光，是人中龙凤，而你我的${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}就是这样的人",
    "早上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}（飞吻加wink）",
    "▷ ︎ı||ııı||ı|3 （翻译：早安${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}˶˃ ᵕ ˂˶ಣ）",
    "清早起床第一句！${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}早上好！",
    "早上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}（阳光且健康地跑步）（做七彩广播体操）（沐浴阳光）",
    "萌萌的小小老子出现╺ωOಣ${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}早上好鸭",
    "₍ᐢ‥ᐢ₎ 书到用时方恨少，${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}早上好不好",
    "早上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}＝﹃＝播报我今天的行程：次饭、碎觉、想泥",
  ];
  /// 早上消息互动文案（按钮1）
  var messageInteractionMorningBtn1Strs = [
    "早上好呀",
    "早安",
    "早早早",
    "早早早小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}",
    "早上好！",
    "有文化的${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}早啊",
    "早呀",
    "早早早小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}",
    "早！上！好！",
    "过于有才了...宝宝早安",

    "早上好呀",
    "早",
    "早上好呀",
    "早早早小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}",
    "早上好呀宝宝",
    "${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}早啊",
    "早呀",
    "早早早小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}",
    "早！上！好！",
    "早安"
  ];
  /// 早上消息互动文案（按钮2）
  var messageInteractionMorningBtn2Strs = [
    "早。",
    "早",
    "早上好呀",
    "早呀",
    "宝宝早安",
    "早！上！好！",
    "早上好呀",
    "早！上！好！",
    "早",
    "早早早",

    "早早早。",
    "早上好呀",
    "早上好呀",
    "早呀",
    "早安~",
    "早！上！好！",
    "早上好呀",
    "早！上！好！",
    "早",
    "早早早"
  ];



  /// 中午消息互动文案
  var messageInteractionNoonStrs = [
    "中午好呀，今天的你依旧是宇宙无敌可爱乖巧善良礼貌的${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}....的${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}！",
    "欢迎收听${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}电台，现在插播一条重要消息，您的小可爱在跟你说午安｡◕ᴗ◕｡",
    "ヽ(`Д´)ﾉ为什么不给我回午安，就因为我没说吗？",
    "中午好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，地球上那么多人我就跟你问了好，希望你不要不识抬举o(´^｀)o",
    "点头yes，摇头no，中午跟你say hello(*･ω< )",
    "我是一名保安，保卫家庭平安，今天我值中班，${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}午安",
    "午安玛卡巴卡，午安汤姆布利柏，午安唔西迪西（提高音量）午安${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}！",
    "中午好📢${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}想你想到快枯萎了📢请你立刻陪陪它📢收到请回复📢",
    "春眠不觉晓，${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}中午好(￣▽￣)~*",
    "午好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，见到你我就#舒坦#心明眼亮精神振奋#食欲大增#脚步轻盈#热爱生活",

    "（开跑车出现）中午好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}~ （停错位置）（被交警拖走）",
    "只许州官放火，不许你离开我。我亲爱的${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，中午好呀",
    "下午${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}⌯˃ ᵕ ˂⌯ಣ我今天吃了汉堡，能不能成为你唯一的堡包",
    "枯藤老树昏鸦，${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}中午好呀",
    "中午好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，我的眼睛本来长这样 OvO 后来看见你后就变成了♡v♡",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}午安～窗外的云在打盹儿，你也眯一会儿吧",
    "Hello${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}中午好！没听到吗？我说中午好呀(⺣◡⺣)♡",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}！中午好！（猛地推门而入！）（推门而入！）（推门而入！）（发现推的是旋转门！）",
    "任何时间，任何地点，可${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}，跟${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}说午安~",
    "（吹口哨）中午好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，有没有想我啊（抛媚眼）（狂亲）（狂亲）（狂亲）"
  ];
  /// 中午消息互动文案（按钮1）
  var messageInteractionNoonBtn1Strs = [
    "午安",
    "午——安——",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}午安呀",
    "中！午！好！",
    "Hello~.",
    "（敬礼）午安",
    "午安~",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}午安呀",
    "午——安——",
    "中午好呀宝宝",

    "午安",
    "午——安——",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}午安呀",
    "中！午！好！",
    "中午好啊",
    "午安",
    "午安~",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}午安呀",
    "午——安——",
    "中午好呀"
  ];
  /// 中午消息互动文案（按钮2）
  var messageInteractionNoonBtn2Strs = [
    "中午好呀",
    "中午好",
    "中午好",
    "午安~",
    "中午好呀",
    "中午好",
    "中！午！好！",
    "收到📢收到📢",
    "中午好",
    "宝宝午安~",

    "中午好呀",
    "中午好",
    "中午好",
    "午安~",
    "中午好呀",
    "中午好",
    "中！午！好！",
    "午安~",
    "中午好",
    "午安~"
  ];



  /// 下午消息互动文案
  var messageInteractionAfternoonStrs = [
    "下午好！先汇报一下，今天也很喜欢你，至于明天喜不喜欢，明天我再来汇报",
    "下午好呀，今天${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}对你的爱意也是不停加加加加加到厌倦",
    "下午好，检测到${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}疲惫值已到达99%，${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}给你抱抱亲亲补充能量~",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好，我今天好困，你肯定要说我熬夜了，其实我没有，我是为你所困（wink）",
    "今天用繁體字跟你說下午好，為什麼呢？因為我對你的喜歡並不簡單",
    "下午好呀${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，累了的话记得休息一下哦✧(≖ ◡ ≖✿ ",
    "天若有情天亦老，亲亲${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好(〃'▽'〃)",
    "下午好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，我今天是三好${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}哦，好困、好饿、好想你(≖ᴗ≖)✧",
    "世界上有五种K，红桃K、方块K、红心K、梅花K，还有一种K是什么K？是你没有跟我说下午好我会伤心的OK?",
    "下午好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，你好久没理我啦，麻烦把手头的事放一放，该来敷衍我了o(￣ε￣*) ",

    "你知道巧克力有什么品种吗？有黑巧、白巧、还有下午遇到你真巧，${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好！",
    "停一下૮(˶ᵔ ᵕ ᵔ˶)ა全世界最可爱的我粗现给${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}说下午好",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好，要不要窝在本Mi怀里睡一觉",
    "本台快讯：现已到达午间时分，超级无敌可爱的${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}在跟你说下午好~",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好呀（爪爪朝你挥手）",
    "嬛嬛一袅楚宫腰，我滴${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好(>ω･* )ﾉ ",
    "（换上刚买的新鞋）下午好呀${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}（走出两步发现错买成带亮灯的儿童版）（匆匆离场）",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好，我今天去钓鱼，你知道钓的什么鱼吗？爱你至死不渝（wink）",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}你不跟我说下午好我就（拆家）（东拆西拆）（上拆下拆）（左拆右拆）",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}下午好，你说抛开我的缺点不谈，我不全是优点吗（wink）是不是很有道理 "
  ];
  /// 下午消息互动文案（按钮1）
  var messageInteractionAfternoonBtn1Strs = [
    "下午好~",
    "下午好",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下午好哦",
    "下午好呀",
    "下午好(〃'▽'〃)",
    "下午好",
    "下午好~",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下！午！好！",

    "下午好~",
    "下午好哟",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下午好哦",
    "下午好呀",
    "下午好(〃'▽'〃)",
    "下午好",
    "下午好~",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下！午！好！"
  ];
  /// 下午消息互动文案（按钮2）
  var messageInteractionAfternoonBtn2Strs = [
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下午好( • ̀ω•́ )✧",
    "下！午！好！",
    "下午好(〃'▽'〃)",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下！午！好！",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下午好呀",
    "下午好~",
    "下午好",

    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下午好( • ̀ω•́ )✧",
    "下！午！好！",
    "下午好(〃'▽'〃)",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下！午！好！",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}下午好呀",
    "下午好呀",
    "下午好~",
    "下午好(>ω･*)ﾉ"
  ];



  /// 晚上消息互动文案
  var messageInteractionEveningStrs = [
    "（压低性感的嗓音）晚上好我的${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，你有没有（被口水呛到）（咳的撕心裂肺）想我啊（故作镇定）",
    "晚上好呀！今天的夜色真美，但我总觉得少了点什么，直到看见你，才发现缺的是你",
    "晚上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}今天过得好吗？有什么倒忙是我可以帮的吗（真诚脸）",
    "晚上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，祝你今晚有个好梦~",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}晚上好，不好也可以，随便你",
    "晚上好（虽然只有三个字，但我想了一天才想出来的）",
    "想亲口对你说晚上好，先亲口再说吧，mua~",
    "晚上好妈咪，我吃了草莓、蓝莓、树莓、蔓越莓、你今天想我了莓？",
    "晚上好（叼玫瑰花）（原地后空翻720°左脚踩右脚，右手抓脚后跟，一个前空翻稳稳落在你面前比心）",
    "呼叫${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}！晚上好！晚上好！收到请回答over！",

    "（帅气出场）${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}（嘴叼玫瑰邪魅一笑）（wink）晚上好",
    "订一份晚上好送给最亲爱的${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}ᶻz₍^_ ̫ _^₎",
    "晚上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}～星星开始值班啦，快把白天的烦恼打包，我帮你统统扔掉！",
    "晚上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，可以对我说晚安吗，如果不可以的话，那算我求你了",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}晚上好😏在干嘛？想我了吗😙",
    "晚上好呀${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，刚刚不小心被蜜蜂蛰了，查了一下是什么蜂毒性那么强，原来是看见你的美貌甘拜下风",
    "${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}晚上好，我刚刚放了个超级响的屁，好尴尬啊，但是没有我想你那么响(*/ω＼*)",
    "晚上好亲爱的${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}，想跟${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}大人更熟吗？很简单，你可以用小鱼干和我套近乎(*･ω< )",
    "晚上好！${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}你今天迷得我神魂颠倒，直接360°旋转倒立扫堂腿接着帅气旋转单膝落地ヾ(･ε･｀*)",
    "（手撑墙靠近）晚上好${globalStoreData.myNickName == '-' ? Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪' : globalStoreData.myNickName}（油漆未干糊了满手）（狼狈离场）"
  ];
  /// 晚上消息互动文案（按钮1）
  var messageInteractionEveningBtn1Strs = [
    "晚上好٩(๑>◡<๑)۶",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}晚上好呀",
    "oi晚上好",
    "晚上好呀",
    "晚上好~",
    "晚上好",
    "晚上好~",
    "晚上好~",
    "Wow...晚好晚好",
    "晚上好！晚上好over！",

    "晚上好٩(๑>◡<๑)۶",
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}晚上好呀",
    "晚好晚好",
    "晚安晚安",
    "晚上好哦",
    "晚上好",
    "晚上好~",
    "晚上好~",
    "Wow...晚好晚好",
    "晚上好！晚上好"
  ];
  /// 晚上消息互动文案（按钮2）
  var messageInteractionEveningBtn2Strs = [
    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}晚上好呀",
    "晚上好",
    "晚上好~",
    "晚好晚好",
    "晚！上！好！",
    "${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}晚上好呀",
    "晚上好( • ̀ω•́ )✧",
    "晚好晚好",
    "晚上好(づ￣3￣)づ",
    "晚上好",

    "小${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}晚上好呀",
    "晚上好",
    "晚上好~",
    "晚安好梦~",
    "晚！上！好！",
    "${globalStoreData.mikaNickName == '-' ? 'Mika' : globalStoreData.mikaNickName}晚上好呀",
    "晚上好( • ̀ω•́ )✧",
    "晚上好哦",
    "晚上好(づ￣3￣)づ",
    "晚上好~"
  ];

  /// 你画我猜提示文案
  var messageGuessingGameTipsStrs = [
    "这道题确实不简单..但在我觉醒的智慧之力面前，答案已经无所遁形了!",
    "聪明的我又在关键时刻出现啦，需要帮忙请举手",
    "（闪亮登场）听到了求助的声音，这道题我会呀",
    "哼哼哼被难住了吧，不要慌，小小题目已被我拿捏！",
    "遇到难题是生活的常态，不过本Mi聪明小脑袋瓜已经破解了它",
    "嗨！就在刚才我想到了这道题的答案，要不要我的帮助呀",
    "o(´^｀)o小小的题目轻轻松松被我解开",
    "经过我精密的思考，这道难题我被拿下，需要帮忙不",
    "唉（傲娇脸）本Mi又聪明了一大截，这道题一看就知道答案了",
    "查询到难题阻止解题进度，知道答案的本Mi赶来帮忙",
  ];

  /// 你画我猜、最强大脑跳过按钮提示文案
  var messageGuessingGameBtn1Strs = [
    "下次一定",
    "我要靠自己",
    "我要自己再想想",
    "让我自己来",
    "放着我自己来",
    "我可以想出来",
    "我自己来吧",
    "先不需要",
    "那我也可以",
    "没事我能行"
  ];

  /// 你画我猜、最强大脑给鱼干按钮提示文案
  var messageGuessingGameBtn2Strs = [
    "我一定要知道",
    "我我我",
    "速速告诉我",
    "请告诉我",
    "快跟我说",
    "需要帮助",
    "那你告诉我",
    "快来帮我",
    "你说说看",
    "快跟我说"
  ];
}