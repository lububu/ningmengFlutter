import 'package:json_annotation/json_annotation.dart';

part 'store_data.g.dart';

@JsonSerializable()
class StoreData extends Object {
  @JsonKey(name: 'parent_cates')
  List<ParentCates> parentCates;

  @JsonKey(name: 'furniture')
  List<Furniture> furniture;

  StoreData(
    this.parentCates,
    this.furniture,
  );

  factory StoreData.fromJson(Map<String, dynamic> srcJson) =>
      _$StoreDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$StoreDataToJson(this);
}

@JsonSerializable()
class ParentCates extends Object {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'cates')
  List<Cates> cates;

  ParentCates(
    this.id,
    this.name,
    this.cates,
  );

  factory ParentCates.fromJson(Map<String, dynamic> srcJson) =>
      _$ParentCatesFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ParentCatesToJson(this);
}

@JsonSerializable()
class Cates extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'icon')
  String? icon;

  @JsonKey(name: 'parent_id')
  int? parentId;

  @JsonKey(name: 'parent_cate_id')
  int? parentCateId;

  @JsonKey(name: 'parent_cate_name')
  String? parentCateName;

  Cates(this.id, this.name, this.icon, this.parentId, this.parentCateId, this.parentCateName);

  factory Cates.fromJson(Map<String, dynamic> srcJson) =>
      _$CatesFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CatesToJson(this);
}

@JsonSerializable()
class Furniture extends Object {
  @JsonKey(name: 'id')
  int id = 0;

  @JsonKey(name: 'parentType')
  int? parentType;

  //0:地板  1：墙壁  4：邮箱 5：木台  2：家具 3：地毯 6：墙饰 100:mika
  @JsonKey(name: 'type')
  String? type;

  //二级分类
  @JsonKey(name: 'cate_id')
  int? cateId = 0;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'pop_img')
  String? popImg;

  @JsonKey(name: 'x')
  double x = 0;

  @JsonKey(name: 'y')
  double y = 0;

  @JsonKey(name: 'anchor_x')
  double anchorX = 0.5;

  @JsonKey(name: 'anchor_y')
  double anchorY = 0.5;

  @JsonKey(name: 'level')
  int? level;

  @JsonKey(name: 'limit_range')
  String? limitRange;

  @JsonKey(name: 'move_able')
  bool? moveAble;

  @JsonKey(name: 'mirror_changed')
  bool mirrorChanged = false;

  @JsonKey(name: 'mirror_chang_able')
  bool mirrorChangAble = true;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'count')
  int count = 0;

  @JsonKey(name: 'width')
  int width = 0;

  @JsonKey(name: 'height')
  int height = 0;

  @JsonKey(name: 'url')
  String? url;

  //点击的图片
  @JsonKey(name: 'click_img')
  String? click_img;

  //点击的url
  @JsonKey(name: 'click_url')
  String? click_url;
  ///是否已点击
  bool isClicked = false;

  bool isEditable = true;

  @JsonKey(name: 'cate')
  Cates? cate;

  ///场景中已使用的数量
  @JsonKey(name: 'usedCount')
  int usedCount = 0;

  bool fromStore = false;

  @JsonKey(name: 'update_timestamp')
  int? update_timestamp;

  ///	稀有度（1-R,2-SR,3-SSR）
  @JsonKey(name: 'grade')
  int? grade;

  ///打折系数
  @JsonKey(name: 'discount')
  double? discount;

  ///	打折后所需小鱼干数量
  @JsonKey(name: 'discountedFish')
  int? discountedFish;

  Furniture(
      {this.id = 0,
      this.height = 0,
      this.name,
      this.img,
      this.x = 0,
      this.y = 0,
      this.anchorX = 0,
      this.anchorY = 0,
      this.level,
      this.limitRange,
      this.moveAble,
      this.fish,
      this.width = 0,
      this.type = "0",
      this.popImg,
      this.count = 0,
      this.isEditable = true,
      this.cateId = 0,
      this.cate,
      this.url,
      this.usedCount = 0,
      this.mirrorChanged = false,
      this.mirrorChangAble = true,
      this.fromStore = false,
      this.parentType,
      this.update_timestamp,
      this.grade,
      this.isClicked =false});

  factory Furniture.fromJson(Map<String, dynamic> srcJson) =>
      _$FurnitureFromJson(srcJson);

  Map<String, dynamic> toJson() => _$FurnitureToJson(this);

  Furniture clone() {
    return Furniture.fromJson(toJson());
  }

  bool canTrans() {
    return isEditable && (type == "2" || type == "3" || type == "6");
  }

  ///填充不可修改的数据
  fillUnChangeAbleData(Furniture furniture) {
    this.height = furniture.height;
    this.name = furniture.name;
    this.img = furniture.img;
    this.anchorX = furniture.anchorX;
    this.anchorY = furniture.anchorY;
    this.limitRange = furniture.limitRange;
    this.moveAble = furniture.moveAble;
    this.fish = furniture.fish;
    this.width = furniture.width;
    this.type = furniture.type;
    this.popImg = furniture.popImg;
    this.isEditable = furniture.isEditable;
    this.cateId = furniture.cateId;
    this.cate = furniture.cate;
    this.url = furniture.url;
    this.mirrorChangAble = furniture.mirrorChangAble;
    this.parentType = furniture.parentType;
    this.update_timestamp = furniture.update_timestamp;
    this.grade = furniture.grade;
    this.discount = furniture.discount;
    this.discountedFish = furniture.discountedFish;
    this.click_img = furniture.click_img;
    this.click_url = furniture.click_url;
  }
}

///Furniture扩展类
extension FurnitureExt on Furniture {
  ///是否只可以替换
  ///地饰、墙纸、邮箱、木台
  bool justReplace() {
    return type == "0" || type == "1" || type == "4" || type == "5";
  }

  getReportJson() {
    return {
      "first_type": cate?.parentCateName ?? "",
      "second_type": cate?.name ?? "",
      "name": name ?? "",
    };
  }
}

//装扮数据
@JsonSerializable()
class DecorationData extends Object {
  @JsonKey(name: 'decorations')
  String decorations;

  DecorationData(
    this.decorations,
  );

  factory DecorationData.fromJson(Map<String, dynamic> srcJson) =>
      _$DecorationDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DecorationDataToJson(this);
}
