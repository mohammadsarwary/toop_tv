import 'package:equatable/equatable.dart';

/// User Profile Model
class UserProfile extends Equatable {
  final String id;
  final String username;
  final String email;
  final String avatarUrl;
  final String subscriptionPlan;
  final DateTime subscriptionExpiry;
  final List<String> favoriteSports;
  final String language;
  final bool darkModeEnabled;
  final bool notificationsEnabled;

  const UserProfile({
    required this.id,
    required this.username,
    required this.email,
    required this.avatarUrl,
    required this.subscriptionPlan,
    required this.subscriptionExpiry,
    required this.favoriteSports,
    this.language = 'English',
    this.darkModeEnabled = true,
    this.notificationsEnabled = true,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatarUrl'] as String,
      subscriptionPlan: json['subscriptionPlan'] as String,
      subscriptionExpiry: DateTime.parse(json['subscriptionExpiry'] as String),
      favoriteSports: (json['favoriteSports'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      language: json['language'] as String? ?? 'English',
      darkModeEnabled: json['darkModeEnabled'] as bool? ?? true,
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'avatarUrl': avatarUrl,
      'subscriptionPlan': subscriptionPlan,
      'subscriptionExpiry': subscriptionExpiry.toIso8601String(),
      'favoriteSports': favoriteSports,
      'language': language,
      'darkModeEnabled': darkModeEnabled,
      'notificationsEnabled': notificationsEnabled,
    };
  }

  UserProfile copyWith({
    String? username,
    String? email,
    String? avatarUrl,
    String? subscriptionPlan,
    DateTime? subscriptionExpiry,
    List<String>? favoriteSports,
    String? language,
    bool? darkModeEnabled,
    bool? notificationsEnabled,
  }) {
    return UserProfile(
      id: id,
      username: username ?? this.username,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      subscriptionExpiry: subscriptionExpiry ?? this.subscriptionExpiry,
      favoriteSports: favoriteSports ?? this.favoriteSports,
      language: language ?? this.language,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  @override
  List<Object?> get props => [
        id,
        username,
        email,
        avatarUrl,
        subscriptionPlan,
        subscriptionExpiry,
        favoriteSports,
        language,
        darkModeEnabled,
        notificationsEnabled,
      ];
}

