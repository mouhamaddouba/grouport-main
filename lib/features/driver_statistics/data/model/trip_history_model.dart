class TripHistoryItem {
  TripHistoryItem.fromJson(Map<String, dynamic> json)
    : id = (json['id'] as num?)?.toInt() ?? 0,
      date = DateTime.tryParse('${json['date']}') ?? DateTime.now(),
      from = '${json['from'] ?? ''}',
      to = '${json['to'] ?? ''}',
      passengers = (json['passengers'] as List? ?? [])
          .map((p) => p is Map ? '${p['name']}' : '$p')
          .toList(),
      points = (json['points'] as num?)?.toInt() ?? 0,
      distanceKm = (json['distance_km'] as num?)?.toDouble(),
      stars = (json['stars'] as num?)?.toInt();

  final int id;
  final DateTime date;
  final String from;
  final String to;
  final List<String> passengers;
  final int points;
  final double? distanceKm;
  final int? stars;
}
