class ProfileModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? location;
  final String? profileImageUrl;
  final bool isVerified;
  final int reportsCount;
  final int foundCount;
  final int points;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.location,
    this.profileImageUrl,
    this.isVerified = false,
    this.reportsCount = 0,
    this.foundCount = 0,
    this.points = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'location': location,
      'profileImageUrl': profileImageUrl,
      'isVerified': isVerified,
      'reportsCount': reportsCount,
      'foundCount': foundCount,
      'points': points,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      location: map['location'],
      profileImageUrl: map['profileImageUrl'],
      isVerified: map['isVerified'] ?? false,
      reportsCount: map['reportsCount']?.toInt() ?? 0,
      foundCount: map['foundCount']?.toInt() ?? 0,
      points: map['points']?.toInt() ?? 0,
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  ProfileModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? location,
    String? profileImageUrl,
    bool? isVerified,
    int? reportsCount,
    int? foundCount,
    int? points,
    DateTime? updatedAt,
  }) {
    return ProfileModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isVerified: isVerified ?? this.isVerified,
      reportsCount: reportsCount ?? this.reportsCount,
      foundCount: foundCount ?? this.foundCount,
      points: points ?? this.points,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
