// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestBean _$TestBeanFromJson(Map<String, dynamic> json) => TestBean(
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList(),
    );

Map<String, dynamic> _$TestBeanToJson(TestBean instance) => <String, dynamic>{
      'result': instance.result,
    };
