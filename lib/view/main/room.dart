// Room 模型
import 'package:json_annotation/json_annotation.dart';
import 'package:mika/view/main/bean/store_data.dart';

part 'room.g.dart';

//装扮配置
@JsonSerializable()
class DecorationConfig {
  final List<Room> rooms;

  DecorationConfig({required this.rooms});

  factory DecorationConfig.fromJson(Map<String, dynamic> json) =>
      _$DecorationConfigFromJson(json);

  Map<String, dynamic> toJson() => _$DecorationConfigToJson(this);
}

@JsonSerializable()
class Room {
  int id;

  //房间类型,1:院子。0：通用房间
  int type;
  int sort;
  bool locked;
  List<Furniture> roles;
  int width, height;

  //墙面的高度
  int diverHeight;

  Room(
      {required this.roles,
      required this.id,
      required this.type,
      required this.width,
      required this.height,
      required this.sort,
      this.locked = false,
      this.diverHeight = 134});

  factory Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);

  Map<String, dynamic> toJson() => _$RoomToJson(this);
}

extension RoomEx on Room {
  bool canAcceptRole(Furniture role, {double? x, double? y}) {
    final positionX = x ?? role.x;
    final positionY = y ?? role.y;
    //0:地板  1：墙壁  4：邮箱 5：木台  2：家具 3：地毯 6：墙饰 100:mika
    if (role.type == "3") {
      return (positionY + role.height) < height && positionY > diverHeight;
    }

    if (role.type == "6") {
      return positionY > 0 && (positionY + role.height) < diverHeight;
    }
    if (role.type == "2" || role.type == "100") {
      final anchorY = positionY + role.height;
      return anchorY > diverHeight && anchorY < height;
    }
    return false;
  }
}
