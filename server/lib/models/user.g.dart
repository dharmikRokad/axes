// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
      id: json['_id'] as String,
      email: json['email'] as String,
      passwordHash: json['passwordHash'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      name: json['name'] as String? ?? '',
      avatarUrl: json['avatarUrl'] as String?,
      timezone: json['timezone'] as String? ?? 'UTC',
      preferences: json['preferences'] == null
          ? const UserPreferences()
          : UserPreferences.fromJson(
              json['preferences'] as Map<String, dynamic>),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      '_id': instance.id,
      'email': instance.email,
      'passwordHash': instance.passwordHash,
      'createdAt': instance.createdAt.toIso8601String(),
      'name': instance.name,
      'avatarUrl': instance.avatarUrl,
      'timezone': instance.timezone,
      'preferences': instance.preferences.toJson(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
