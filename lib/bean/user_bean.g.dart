// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserBean _$UserBeanFromJson(Map<String, dynamic> json) => UserBean(
      code: json['code'] as String?,
      name: json['name'] as String?,
      openid: json['openid'] as String?,
      qq_id: json['qq_id'] as String?,
      apple_id: json['apple_id'] as String?,
      phone: json['phone'] as String?,
      head: json['head'] as String?,
      birthday: json['birthday'] as String?,
      gender: json['gender'] as String?,
      constellation: json['constellation'] as String?,
      create_time: json['create_time'] as String?,
      rong_token: json['rong_token'] as String?,
      other_user: json['other_user'] == null
          ? null
          : BindUserBean.fromJson(json['other_user'] as Map<String, dynamic>),
      mika: json['mika'] == null
          ? null
          : MikaBean.fromJson(json['mika'] as Map<String, dynamic>),
      hatch: json['hatch'] == null
          ? null
          : HatchBean.fromJson(json['hatch'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserBeanToJson(UserBean instance) => <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'openid': instance.openid,
      'qq_id': instance.qq_id,
      'apple_id': instance.apple_id,
      'phone': instance.phone,
      'head': instance.head,
      'birthday': instance.birthday,
      'gender': instance.gender,
      'constellation': instance.constellation,
      'create_time': instance.create_time,
      'rong_token': instance.rong_token,
      'mika': instance.mika,
      'other_user': instance.other_user,
      'hatch': instance.hatch,
    };

MikaBean _$MikaBeanFromJson(Map<String, dynamic> json) => MikaBean(
      name: json['name'] as String?,
      mika_no: json['mika_no'] as String?,
      start_time: json['start_time'] as String?,
      level: (json['level'] as num?)?.toInt(),
      yoke: (json['yoke'] as num?)?.toInt(),
      my_yoke: (json['my_yoke'] as num?)?.toInt(),
      room: (json['room'] as num?)?.toInt(),
      max_room: (json['max_room'] as num?)?.toInt(),
      hatch_time: json['hatch_time'] as String?,
      inviter: json['inviter'] as bool? ?? true,
      auto_destroy_time: (json['auto_destroy_time'] as num?)?.toInt() ?? 0,
    )..last_day = json['last_day'] as String?;

Map<String, dynamic> _$MikaBeanToJson(MikaBean instance) => <String, dynamic>{
      'name': instance.name,
      'mika_no': instance.mika_no,
      'start_time': instance.start_time,
      'last_day': instance.last_day,
      'level': instance.level,
      'yoke': instance.yoke,
      'my_yoke': instance.my_yoke,
      'room': instance.room,
      'max_room': instance.max_room,
      'hatch_time': instance.hatch_time,
      'inviter': instance.inviter,
      'auto_destroy_time': instance.auto_destroy_time,
    };

BindUserBean _$BindUserBeanFromJson(Map<String, dynamic> json) => BindUserBean(
      code: json['code'] as String?,
      name: json['name'] as String?,
      gender: json['gender'] as String?,
      register_type: json['register_type'] as String?,
      head: json['head'] as String?,
      can_restore: json['can_restore'] as bool?,
      constellation: json['constellation'] as String?,
      birthday: json['birthday'] as String?,
    );

Map<String, dynamic> _$BindUserBeanToJson(BindUserBean instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'gender': instance.gender,
      'register_type': instance.register_type,
      'head': instance.head,
      'can_restore': instance.can_restore,
      'constellation': instance.constellation,
      'birthday': instance.birthday,
    };

SignBean _$SignBeanFromJson(Map<String, dynamic> json) => SignBean(
      has_signed: json['has_signed'] as bool? ?? false,
    );

Map<String, dynamic> _$SignBeanToJson(SignBean instance) => <String, dynamic>{
      'has_signed': instance.has_signed,
    };

UserExtraBean _$UserExtraBeanFromJson(Map<String, dynamic> json) =>
    UserExtraBean(
      json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$UserExtraBeanToJson(UserExtraBean instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

HatchBean _$HatchBeanFromJson(Map<String, dynamic> json) => HatchBean(
      has_signed: json['has_signed'] as bool?,
      has_hatched: json['has_hatched'] as bool?,
      hatch_time: json['hatch_time'] as String?,
      speed_hours: (json['speed_hours'] as num?)?.toInt(),
      start_sign_timestamp: (json['start_sign_timestamp'] as num?)?.toInt(),
      sign_codes: (json['sign_codes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$HatchBeanToJson(HatchBean instance) => <String, dynamic>{
      'has_signed': instance.has_signed,
      'has_hatched': instance.has_hatched,
      'hatch_time': instance.hatch_time,
      'speed_hours': instance.speed_hours,
      'start_sign_timestamp': instance.start_sign_timestamp,
      'sign_codes': instance.sign_codes,
    };
