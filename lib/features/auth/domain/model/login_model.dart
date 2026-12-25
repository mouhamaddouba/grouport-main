class CarInfo {
  CarInfo({required this.model, required this.color, required this.number});

  final String model;
  final String color;
  final String number;

  static CarInfo? fromJson(dynamic json) {
    if (json is! Map) return null;
    return CarInfo(
      model: '${json['model'] ?? ''}',
      color: '${json['color'] ?? ''}',
      number: '${json['number'] ?? ''}',
    );
  }

  Map<String, dynamic> toJson() => {
    'model': model,
    'color': color,
    'number': number,
  };
}

class UserData {
  UserData({required this.name, required this.phone, required this.apiToken});
  late final String name;
  late final String phone;
  late final String userType;
  late final String? apiToken;
  int? id;
  String? image;
  int? points;
  double? rating;
  int? ridesCount;
  CarInfo? car;

  bool get isDriver => userType == 'driver';

  UserData.fromJson(Map<String, dynamic> json) {
    id = json['id'] is int ? json['id'] : int.tryParse('${json['id']}');
    name = '${json['name'] ?? ''}';
    phone = '${json['phone'] ?? ''}';
    final roles = json['roles'];
    userType = roles is List && roles.isNotEmpty && roles[0] is Map
        ? '${roles[0]['name'] ?? 'customer'}'
        : 'customer';
    apiToken = json['api_token'];
    image = json['image'];
    final balance = json['balance'];
    points = balance is Map ? (balance['amount'] as num?)?.toInt() : null;
    rating = (json['rating'] as num?)?.toDouble();
    ridesCount = (json['rides_count'] as num?)?.toInt();
    car = CarInfo.fromJson(json['car']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['phone'] = phone;
    data['api_token'] = apiToken;
    data['image'] = image;
    data['balance'] = {'amount': points};
    data['roles'] = [
      {'name': userType},
    ];
    data['rating'] = rating;
    data['rides_count'] = ridesCount;
    data['car'] = car?.toJson();
    return data;
  }
}
