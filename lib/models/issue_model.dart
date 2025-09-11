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
  final String status; // 'Pending', 'In Progress', 'Resolved'
  final String? userVote; // 'up', 'down', or null

  IssueModel({
    required this.id,
    required this.userId,
    required this.userName,
    this.userAvatar = '',
    required this.description,
    this.imageUrls = const [],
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
    String? id,
    String? userId,
    String? userName,
    String? userAvatar,
    String? description,
    List<String>? imageUrls,
    String? department,
    String? location,
    DateTime? timestamp,
    int? upvotes,
    int? downvotes,
    String? status,
    String? userVote,
  }) {
    return IssueModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      description: description ?? this.description,
      imageUrls: imageUrls ?? this.imageUrls,
      department: department ?? this.department,
      location: location ?? this.location,
      timestamp: timestamp ?? this.timestamp,
      upvotes: upvotes ?? this.upvotes,
      downvotes: downvotes ?? this.downvotes,
      status: status ?? this.status,
      userVote: userVote ?? this.userVote,
    );
  }
}
