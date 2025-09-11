class UserModel {
  final String id;
  final String name;
  final String email;
  final String mobile;
  final String? aadhaar;
  final String profileImage;
  final DateTime memberSince;
  final int reportsCount;
  final int votesReceived;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    this.aadhaar,
    this.profileImage = '',
    required this.memberSince,
    this.reportsCount = 0,
    this.votesReceived = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'] ?? '',
      aadhaar: json['aadhaar'],
      profileImage: json['profileImage'] ?? '',
      memberSince: json['memberSince'] != null 
          ? DateTime.parse(json['memberSince'])
          : DateTime.now(),
      reportsCount: json['reportsCount'] ?? 0,
      votesReceived: json['votesReceived'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobile': mobile,
      'aadhaar': aadhaar,
      'profileImage': profileImage,
      'memberSince': memberSince.toIso8601String(),
      'reportsCount': reportsCount,
      'votesReceived': votesReceived,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? mobile,
    String? aadhaar,
    String? profileImage,
    DateTime? memberSince,
    int? reportsCount,
    int? votesReceived,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      aadhaar: aadhaar ?? this.aadhaar,
      profileImage: profileImage ?? this.profileImage,
      memberSince: memberSince ?? this.memberSince,
      reportsCount: reportsCount ?? this.reportsCount,
      votesReceived: votesReceived ?? this.votesReceived,
    );
  }
}
