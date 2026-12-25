import 'package:grouport/features/auth/domain/model/login_model.dart';

class AppliedUserModel {
  AppliedUserModel({
    required this.phone,
    required this.name,
    this.id = 0,
    this.tripVsTripRequest = 0,
    this.rating,
    this.car,
    this.destination,
  });
  late final String phone;
  Destination? destination;
  late final int id;
  late final String name;
  late final int tripVsTripRequest;
  double? rating;
  CarInfo? car;

  AppliedUserModel.fromJson(Map<String, dynamic> json) {
    id = (json['id'] as num?)?.toInt() ?? 0;
    phone = '${json['phone'] ?? ''}';
    destination = json['destination'] is Map
        ? Destination.fromJson(Map<String, dynamic>.from(json['destination']))
        : null;
    name = '${json['name'] ?? ''}';
    final request = json['tripVsTripRequest'];
    tripVsTripRequest = request is Map
        ? (request['id'] as num?)?.toInt() ?? 0
        : 0;
    rating = (json['rating'] as num?)?.toDouble();
    car = CarInfo.fromJson(json['car']);
  }
}

class Destination {
  Destination({
    required this.updatedAt,
    required this.latitude,
    required this.name,
    required this.createdAt,
    required this.id,
    required this.longitude,
    required this.status,
  });
  late final String updatedAt;
  late final String latitude;
  late final String name;
  late final String createdAt;
  late final int id;
  late final String longitude;
  late final int status;

  Destination.fromJson(Map<String, dynamic> json) {
    updatedAt = '${json['updated_at'] ?? ''}';
    latitude = '${json['latitude']}';
    name = '${json['name'] ?? ''}';
    createdAt = '${json['created_at'] ?? ''}';
    id = (json['id'] as num?)?.toInt() ?? 0;
    longitude = '${json['longitude']}';
    status = (json['status'] as num?)?.toInt() ?? 1;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['updated_at'] = updatedAt;
    data['latitude'] = latitude;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['id'] = id;
    data['longitude'] = longitude;
    data['status'] = status;
    return data;
  }
}

class TripVsTripRequest {
  TripVsTripRequest({
    required this.tripId,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
    required this.tripRequestId,
  });
  late final int tripId;
  late final String updatedAt;
  late final String createdAt;
  late final int id;
  late final int tripRequestId;

  TripVsTripRequest.fromJson(Map<String, dynamic> json) {
    tripId = json['trip_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
    tripRequestId = json['trip_request_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['trip_id'] = tripId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    data['trip_request_id'] = tripRequestId;
    return data;
  }
}
