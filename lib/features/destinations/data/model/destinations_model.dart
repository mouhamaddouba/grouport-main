class DestinationsModel {
  DestinationsModel({
    required this.response,
  });
  late final List<SingleDestination> response;

  DestinationsModel.fromJson(Map<String, dynamic> json) {
    response = List.from(json['response'])
        .map((e) => SingleDestination.fromJson(e))
        .toList();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['response'] = response.map((e) => e.toJson()).toList();
    return data;
  }
}

class SingleDestination {
  SingleDestination({
    required this.id,
    required this.name,
    required this.longitude,
    required this.latitude,
  });
  late final int id;
  late final String name;
  late final String longitude;
  late final String latitude;

  SingleDestination.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'] ?? 'name';
    longitude = json['longitude'];
    latitude = json['latitude'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    return data;
  }
}
