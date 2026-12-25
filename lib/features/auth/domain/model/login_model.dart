class UserData {
  UserData({
    required this.name,
    required this.phone,
    required this.apiToken,
  });
  late final String name;
  late final String phone;
  late final String userType;
  late final String? apiToken;
  String? image;
  int? points;

  UserData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    phone = json['phone'];
    userType = json['roles'][0]['name'] ?? 'customer';
    apiToken = json['api_token'];
    image = json['image'];
    points = json['balance']['amount'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['phone'] = phone;
    data['api_token'] = apiToken;
    data['image'] = image;
    data['balance'] = {};
    data['balance']['amount'] = points;
    data['roles'] = [{}];
    data['roles'][0]['name'] = userType;
    return data;
  }
}
