import 'package:json_annotation/json_annotation.dart';

part 'test_bean.g.dart';//这行代码必须先配置，配置规则就是该文件的后缀从.dart=>.g.dart

@JsonSerializable()
class TestBean {
  TestBean({this.result});
  factory TestBean.fromJson(Map<String, dynamic> json) => _$TestBeanFromJson(json);

  final List<List<String>>? result;

  Map<String, dynamic> toJson() => _$TestBeanToJson(this);
}