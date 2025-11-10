import 'dart:math';

import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mika/utils/timeUtils.dart';
import 'package:mika/utils/utils.dart';

import 'level_up_bean.dart';

part 'user_bean.g.dart'; //这行代码必须先配置，配置规则就是该文件的后缀从.dart=>.g.dart

@JsonSerializable()
class UserBean {
  UserBean(
      {this.code,
      this.name,
      this.openid,
      this.qq_id,
      this.apple_id,
      this.phone,
      this.head,
      this.birthday,
      this.gender,
      this.constellation,
      this.create_time,
      this.rong_token,
      this.other_user,
      this.mika,
      this.hatch});

  factory UserBean.fromJson(Map<String, dynamic> json) =>
      _$UserBeanFromJson(json);

  String? code = "";

  String? name = "";
  String? openid = "";
  String? qq_id = "";
  String? apple_id = "";
  String? phone = "";
  String? head = "";
  String? birthday = "";
  String? gender = "";
  String? constellation = "";
  String? create_time = "";
  String? rong_token = "";
  MikaBean? mika;
  BindUserBean? other_user;
  HatchBean? hatch;

  Map<String, dynamic> toJson() => _$UserBeanToJson(this);
}

@JsonSerializable()
class MikaBean {
  factory MikaBean.fromJson(Map<String, dynamic> json) =>
      _$MikaBeanFromJson(json);

  MikaBean(
      {this.name,
      this.mika_no,
      this.start_time,
      this.level,
      this.yoke,
      this.my_yoke,
      this.room,
      this.max_room,
      this.hatch_time,
      this.inviter = true,
      this.auto_destroy_time = 0});
  String? name = "-";
  String? mika_no = "";
  String? start_time = "";
  String? last_day = "";
  //幼儿期从1开始，
  int? level = 0;
  int? yoke = 0;
  int? my_yoke = 0;
  int? room = 1;
  int? max_room = 1;
  String? hatch_time = "";
  bool inviter = false;
  int? auto_destroy_time = 0;
  Map<String, dynamic> toJson() => _$MikaBeanToJson(this);
}

@JsonSerializable()
class BindUserBean {
  factory BindUserBean.fromJson(Map<String, dynamic> json) =>
      _$BindUserBeanFromJson(json);

  BindUserBean(
      {this.code,
      this.name,
      this.gender,
      this.register_type,
      this.head,
      this.can_restore,
      this.constellation,
      this.birthday});

  String? code = "";
  String? name = "";
  String? gender = "";
  String? register_type = "";
  String? head = "";
  bool? can_restore;
  String? constellation = "";
  String? birthday = "";

  Map<String, dynamic> toJson() => _$BindUserBeanToJson(this);
}

///签订契约
@JsonSerializable()
class SignBean {
  factory SignBean.fromJson(Map<String, dynamic> json) =>
      _$SignBeanFromJson(json);

  SignBean({this.has_signed = false});

  bool has_signed = false;

  Map<String, dynamic> toJson() => _$SignBeanToJson(this);
}

///用户额外信息
@JsonSerializable()
class UserExtraBean {
  factory UserExtraBean.fromJson(Map<String, dynamic> json) =>
      _$UserExtraBeanFromJson(json);

  UserExtraBean(this.data);

  Map<String, dynamic>? data;

  Map<String, dynamic> toJson() => _$UserExtraBeanToJson(this);
}

@JsonSerializable()
class HatchBean {
  factory HatchBean.fromJson(Map<String, dynamic> json) =>
      _$HatchBeanFromJson(json);

  HatchBean(
      {this.has_signed,
      this.has_hatched,
      this.hatch_time,
      this.speed_hours,
      this.start_sign_timestamp,
      this.sign_codes});

  //是否签订双手契约
  bool? has_signed = false;

  //	是否一起破壳
  bool? has_hatched = false;

  //	破壳时间
  String? hatch_time;

  //		做任务加的小时数
  int? speed_hours = 0;

  // 	开始签到时间戳
  int? start_sign_timestamp = 0;
  List<String>? sign_codes;

  Map<String, dynamic> toJson() => _$HatchBeanToJson(this);
}

extension BindUserBeanEx on BindUserBean {
  //年龄
  int get age {
    if (birthday == null || birthday!.isEmpty || birthday == "未知") {
      return 0;
    }
    DateTime today = DateTime.now();
    DateTime birth = DateTime.parse(birthday!); // 解析出生日期

    int age = today.year - birth.year;

    // 检查生日是否过了，如果还没过，年龄要减 1
    if (today.month < birth.month ||
        (today.month == birth.month && today.day < birth.day)) {
      age--;
    }
    return age;
  }
}

extension MikaBeanEx on MikaBean {
  //获取领证多少天
  int get getDays {
    DateTime today = DateTime.now();
    DateTime targetDate = DateTime.parse(start_time!); // 原始目标日期
    var daysDiff = TimeUtils.calculateNaturalDayDifference(today, targetDate);
    return daysDiff.abs() + 1;
  }

  //获取领证日期
  String get getHatchDate {
    String hatchDate = "";
    if (start_time?.isNotEmpty ?? true) {
      hatchDate = Jiffy.parse(start_time!.substring(0, 10))
          .format(pattern: '领证日期: yyyy年M月d日');
    }
    return hatchDate;
  }
}

extension UserBeanEx on UserBean {
  // 是否已绑定闺蜜
  bool isBindFriend() {
    return (mika?.mika_no?.isNotEmpty ?? false) && (other_user != null);
  }

  // 是否已绑定信息
  bool isBindInfo() {
    return (name?.isNotEmpty ?? false) &&
        (gender?.isNotEmpty ?? false) &&
        (birthday?.isNotEmpty ?? false) &&
        (constellation?.isNotEmpty ?? false);
  }

  bool isStartSign() {
    return (hatch?.start_sign_timestamp ?? 0) > 0;
  }

  String defaultHead() {
    return (mika?.inviter == true)
        ? assetPath("default_head_1.webp")
        : assetPath("default_head_2.webp");
  }

  String otherDefaultHead() {
    return (mika?.inviter == true)
        ? assetPath("default_head_2.webp")
        : assetPath("default_head_1.webp");
  }

  // 头像是否为空
  bool isHeadNot() {
    return (head?.isNotEmpty ?? false);
  }

  bool canShowLockRoom() {
    return !((mika?.level ?? 0) == 3 && ((mika?.room ?? 0) == 4));
  }

  bool roomIsLock() {
    print("锁定状态:${mika?.level}   ");
    if (((mika?.level ?? 0) < 1)) {
      return true;
    }

    ///最多可拥有的房间
    final maxRoom = mika?.max_room ?? ((mika?.level ?? 0) + 1);
    return (maxRoom <= (((mika?.room ?? 0))));
  }

  int get fullLevel {
    if ((mika?.level ?? 0) > 0) {
      return mika!.level!;
    } else if (inBaby()) {
      return 0;
    } else if (inHatch()) {
      //破蛋中
      return -1;
    } else if (inSign()) {
      //签约中
      return -2;
    } else {
      //未绑定
      return -3;
    }
  }

  //年龄
  int get age {
    if (birthday == null || birthday!.isEmpty || birthday == "未知") {
      return 0;
    }
    DateTime today = DateTime.now();
    DateTime birth;
    try {
      birth = DateTime.parse(birthday!); // 解析出生日期
    } catch (e) {
      print(e);
      birth = DateTime.now();
    }

    int age = today.year - birth.year;

    // 检查生日是否过了，如果还没过，年龄要减 1
    if (today.month < birth.month ||
        (today.month == birth.month && today.day < birth.day)) {
      age--;
    }
    return age;
  }

  ///在等待绑定中
  inBind() {
    return (mika?.mika_no?.isEmpty ?? true);
  }

  ///是否在等待签约中
  inSign() {
    return hatch != null && hatch!.has_signed == false;
  }

  ///是否在等待破壳
  inHatch() {
    return hatch != null &&
        hatch!.has_signed == true &&
        hatch!.has_hatched == false;
  }

  ///是否在婴儿状态
  inBaby() {
    return hatch != null && hatch!.has_hatched == true && mika!.level == 0;
  }

  ///是否在至少幼儿期
  lestBoy() {
    return (mika?.level ?? 0) > 0;
  }

  ///是否需要升级了
  needLevelUp(LevelUpBean? levelUpConfig) {
    if (levelUpConfig?.items?.isEmpty ?? true) {
      return false;
    }
    final level = mika?.level ?? 0;
    final yoke = mika?.yoke ?? 0;
    if (level <= 0 || yoke <= 0) {
      return false;
    }

    final items = levelUpConfig!.items!;
    final nextLevelConfig =
        items.firstWhereOrNull((element) => ((element.level ?? 0) > level));
    if (nextLevelConfig == null) {
      return false;
    }
    return yoke >= (nextLevelConfig.yoke ?? 0);
  }

  ///当前升级进度
  yokeProgress(LevelUpBean? levelUpConfig) {
    if ((mika?.level ?? 0) < 1) {
      return 0.0;
    }
    final item = levelUpConfig?.items?.firstWhereOrNull(
        (element) => (element.level) == ((mika?.level ?? 0) + 1));
    if (item == null) {
      return 0.0;
    }
    if (item.yoke == null || item.yoke! <= 0) {
      return 0.0;
    }
    return min((mika?.yoke ?? 0) / (item.yoke ?? 100), 1.0);
  }

  //获取是什么登录的
  LoginType get loginType {
    if (openid?.isNotEmpty ?? false) {
      return LoginType.wechat;
    }
    if (qq_id?.isNotEmpty ?? false) {
      return LoginType.qq;
    }
    if (apple_id?.isNotEmpty ?? false) {
      return LoginType.apple;
    }
    if (phone?.isNotEmpty ?? false) {
      return LoginType.phone;
    }
    return LoginType.phone;
  }

  String get loginTypeStr {
    var logType = loginType;
    switch (logType) {
      case LoginType.wechat:
        return "微信登录";
      case LoginType.qq:
        return "QQ登录";
      case LoginType.apple:
        return "苹果登录";
      case LoginType.phone:
        return "手机登录";
    }
  }

  String get loginTypeToOtherStr {
    var logType = other_user?.register_type;
    var loginType = "";
    switch (logType) {
      case "WECHAT":
        loginType = "微信登录";
      case "QQ":
        loginType = "QQ登录";
      case "APPLE":
        loginType = "苹果登录";
      case "VISITOR": // 华为临时设备登录
        loginType = "设备登录";
    }
    return loginType;
  }

  /// 获取成长阶段
  String getLevelWord() {
    var stage = "";
    switch (mika?.level) {
      case 1:
        stage = "幼儿期";
        break;
      case 2:
        stage = "少年期";
        break;
      case 3:
        stage = "青年期";
        break;
      default:
        stage = "婴儿期";
    }

    return stage;
  }
}

//登录枚举
enum LoginType {
  phone, // 手机号登录
  wechat, // 微信登录
  qq, // QQ 登录
  apple, // Apple 登录
}
