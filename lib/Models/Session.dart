class Session {
  final String id;
  final String personalAccessToken;
  final String userID;
  final String userName;
  final String platform;
  final String device;
  final String location;
  final String deviceToken;
  final String createAt;
  final String updatedAt;

  Session({
    required this.id,
    required this.personalAccessToken,
    required this.userID,
    required this.userName,
    required this.platform,
    required this.device,
    required this.location,
    required this.deviceToken,
    required this.createAt,
    required this.updatedAt,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'].toString(),
      personalAccessToken: json['personal_access_token_id'].toString(),
      userName: json['user_name'],
      userID: json['user_id'].toString(),
      platform: json['platform'],
      location: json['location'],
      deviceToken: json['device_token'],
      device: json['device'],
      createAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

}