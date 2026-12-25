class DestinationsPathModel {
  DestinationsPathModel({required this.response});
  late final List<Response> response;

  DestinationsPathModel.fromJson(Map<String, dynamic> json) {
    response = List.from(json['response'])
        .map((e) => Response.fromJson(e))
        .toList();
  }
}

class Response {
  Response({
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.id,
  });
  late final String latitude;
  late final String longitude;
  late final String name;
  late final int id;

  Response.fromJson(Map<String, dynamic> json) {
    latitude = '${json['latitude']}';
    longitude = '${json['longitude']}';
    name = '${json['name'] ?? ''}';
    id = (json['id'] as num?)?.toInt() ?? 0;
  }
}
