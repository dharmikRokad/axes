import 'package:axes_server/models/user_preferences.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

/// Registered user account and settings.
@freezed
abstract class User with _$User {
  /// Creates a [User] record.
  const factory User({
    @JsonKey(name: '_id') required String id,
    required String email,
    required String passwordHash,
    required DateTime createdAt,
    @Default('') String name,
    String? avatarUrl,
    @Default('UTC') String timezone,
    @Default(UserPreferences()) UserPreferences preferences,
    DateTime? updatedAt,
  }) = _User;

  /// Deserializes a [User] from JSON.
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

/// Safe public serialization helpers for [User].
extension UserPublicX on User {
  /// Returns a JSON map suitable for API responses without `passwordHash`.
  Map<String, dynamic> toPublicJson() {
    final json = toJson()..remove('passwordHash');
    return json;
  }
}
