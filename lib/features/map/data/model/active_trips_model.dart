import 'package:grouport/features/auth/domain/model/login_model.dart';

class ActiveTripsModel {
  ActiveTripsModel({required this.response});
  late final List<SingleTrip> response;

  ActiveTripsModel.fromJson(Map<String, dynamic> json) {
    response = List.from(json['response'])
        .map((e) => SingleTrip.fromJson(e))
        .toList();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['response'] = response.map((e) => e.toJson()).toList();
    return data;
  }
}

class SingleTrip {
  SingleTrip({
    required this.id,
    required this.driverUserId,
    required this.longitude,
    required this.latitude,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.driver,
  });
  late final int id;
  late final int driverUserId;
  late final String longitude;
  late final String latitude;
  late final int status;
  late final String createdAt;
  late final String updatedAt;
  late final Driver driver;
  double? distanceKm;
  int? etaMinutes;
  int? seatsLeft;
  String? destinationName;

  SingleTrip.fromJson(Map<String, dynamic> json) {
    id = (json['id'] as num).toInt();
    driverUserId = (json['driver_user_id'] as num).toInt();
    longitude = '${json['longitude']}';
    latitude = '${json['latitude']}';
    status = (json['status'] as num?)?.toInt() ?? 0;
    createdAt = '${json['created_at'] ?? ''}';
    updatedAt = '${json['updated_at'] ?? ''}';
    driver = Driver.fromJson(Map<String, dynamic>.from(json['driver']));
    distanceKm = (json['distance_km'] as num?)?.toDouble();
    etaMinutes = (json['eta_min'] as num?)?.toInt();
    seatsLeft = (json['seats_left'] as num?)?.toInt();
    final destination = json['destination'];
    destinationName = destination is Map ? '${destination['name']}' : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['driver_user_id'] = driverUserId;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['driver'] = driver.toJson();
    return data;
  }
}

class Driver {
  Driver({required this.id, required this.name, required this.phone});
  late final int id;
  late final String name;
  late final String phone;
  double? rating;
  CarInfo? car;

  Driver.fromJson(Map<String, dynamic> json) {
    id = (json['id'] as num).toInt();
    name = '${json['name'] ?? ''}';
    phone = '${json['phone'] ?? ''}';
    rating = (json['rating'] as num?)?.toDouble();
    car = CarInfo.fromJson(json['car']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['phone'] = phone;
    return data;
  }
}
