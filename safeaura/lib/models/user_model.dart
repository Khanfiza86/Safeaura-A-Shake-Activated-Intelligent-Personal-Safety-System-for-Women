// lib/models/user_model.dart
class UserModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String? avatarUrl;
  final bool isVerified;
  final DateTime joinedAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.avatarUrl,
    this.isVerified = false,
    required this.joinedAt,
  });

  UserModel copyWith({
    String? name,
    String? phone,
    String? email,
    String? avatarUrl,
    bool? isVerified,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isVerified: isVerified ?? this.isVerified,
      joinedAt: joinedAt,
    );
  }

  /// Dummy user for demo
  static UserModel get dummy => UserModel(
        id: 'usr_001',
        name: 'Fiza Khan',
        phone: '+91 8200877584',
        email: 'fizaa8065@email.com',
        isVerified: true,
        joinedAt: DateTime(2024, 6, 1),
      );

  String? get initials => null;
}
