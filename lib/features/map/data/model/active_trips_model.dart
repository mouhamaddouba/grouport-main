class ActiveTripsModel {
  ActiveTripsModel({
    required this.response,
  });
  late final List<SingleTrip> response;

  ActiveTripsModel.fromJson(Map<String, dynamic> json) {
    response =
        List.from(json['response']).map((e) => SingleTrip.fromJson(e)).toList();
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

  SingleTrip.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    driverUserId = json['driver_user_id'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    driver = Driver.fromJson(json['driver']);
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
  Driver({
    required this.id,
    required this.name,
    required this.phone,
  });
  late final int id;
  late final String name;
  late final String phone;
  Driver.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
