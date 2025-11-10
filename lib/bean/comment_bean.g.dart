// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommentBean _$CommentBeanFromJson(Map<String, dynamic> json) => CommentBean(
      (json['status'] as num?)?.toInt(),
      (json['keywords'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$CommentBeanToJson(CommentBean instance) =>
    <String, dynamic>{
      'status': instance.status,
      'keywords': instance.keywords,
    };
