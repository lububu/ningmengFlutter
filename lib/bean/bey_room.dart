import 'package:json_annotation/json_annotation.dart';

part 'bey_room.g.dart';

@JsonSerializable()
class BeyRoom extends Object {
  @JsonKey(name: 'room')
  int room;

  @JsonKey(name: 'fish')
  int fish;

  BeyRoom(
    this.room,
    this.fish,
  );

  factory BeyRoom.fromJson(Map<String, dynamic> srcJson) =>
      _$BeyRoomFromJson(srcJson);

  Map<String, dynamic> toJson() => _$BeyRoomToJson(this);
}
