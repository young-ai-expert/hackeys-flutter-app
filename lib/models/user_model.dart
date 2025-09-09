class UserModel {
  final String id;
  final String name;
  final String email;
  final String mobile;
  final String profileImage;
  final DateTime memberSince;
  final int reportsCount;
  final int votesReceived;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.profileImage,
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
      'profileImage': profileImage,
      'memberSince': memberSince.toIso8601String(),
      'reportsCount': reportsCount,
      'votesReceived': votesReceived,
    };
  }
}
