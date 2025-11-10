import 'package:json_annotation/json_annotation.dart';

part 'other_info.g.dart';



@JsonSerializable()
class OtherInfo extends Object {

  String? name;

  String? head;

  String? code;

  bool? can_restore;

  String? constellation;

  String? birthday;

  @JsonKey(name: 'histories')
  List<Histories>? histories;

  OtherInfo(
      {this.name,
      this.head,
      this.code,
      this.can_restore,
      this.constellation,
      this.birthday,
      this.histories});

  factory OtherInfo.fromJson(Map<String, dynamic> srcJson) => _$OtherInfoFromJson(srcJson);

  Map<String, dynamic> toJson() => _$OtherInfoToJson(this);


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

}

///历史匹配记录
@JsonSerializable()
class Histories extends Object {

  @JsonKey(name: 'mika_no')
  String mikaNo;

  @JsonKey(name: 'start_time')
  String? startTime;

  @JsonKey(name: 'last_day')
  String? lastDay;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'room')
  int? room;

  @JsonKey(name: 'stones')
  int? stones;

  @JsonKey(name: 'funiture_count')
  int? funitureCount;

  String? name;

  Histories(this.mikaNo,this.startTime,this.lastDay,this.fish,this.stones,this.funitureCount,);

  factory Histories.fromJson(Map<String, dynamic> srcJson) => _$HistoriesFromJson(srcJson);

  Map<String, dynamic> toJson() => _$HistoriesToJson(this);

}

extension OtherInfoEx on OtherInfo {

  // 头像是否为空
  bool isHeadNot() {
    return (head?.isNotEmpty ?? false);
  }
}

