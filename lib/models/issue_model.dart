class IssueModel {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String description;
  final List<String> imageUrls;
  final String department;
  final String location;
  final DateTime timestamp;
  final int upvotes;
  final int downvotes;
  final String status;
  final String? userVote;

  IssueModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.description,
    required this.imageUrls,
    required this.department,
    required this.location,
    required this.timestamp,
    this.upvotes = 0,
    this.downvotes = 0,
    this.status = 'Pending',
    this.userVote,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userAvatar: json['userAvatar'] ?? '',
      description: json['description'] ?? '',
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      department: json['department'] ?? '',
      location: json['location'] ?? '',
      timestamp: json['timestamp'] != null 
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
      upvotes: json['upvotes'] ?? 0,
      downvotes: json['downvotes'] ?? 0,
      status: json['status'] ?? 'Pending',
      userVote: json['userVote'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userAvatar': userAvatar,
      'description': description,
      'imageUrls': imageUrls,
      'department': department,
      'location': location,
      'timestamp': timestamp.toIso8601String(),
      'upvotes': upvotes,
      'downvotes': downvotes,
      'status': status,
      'userVote': userVote,
    };
  }

  IssueModel copyWith({
    String? userVote,
    int? upvotes,
    int? downvotes,
    String? status,
  }) {
    return IssueModel(
      id: id,
      userId: userId,
      userName: userName,
      userAvatar: userAvatar,
      description: description,
      imageUrls: imageUrls,
      department: department,
      location: location,
      timestamp: timestamp,
      upvotes: upvotes ?? this.upvotes,
      downvotes: downvotes ?? this.downvotes,
      status: status ?? this.status,
      userVote: userVote ?? this.userVote,
    );
  }
}
