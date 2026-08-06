import 'package:latlong2/latlong.dart';

class Train {
  final String id;
  final double lat;
  final double lng;
  final double speed;
  final String lastStation;
  final String status;
  final String destination;
  final String line;
  final DateTime lastUpdate;

  Train({
    required this.id,
    required this.lat,
    required this.lng,
    required this.speed,
    required this.lastStation,
    required this.status,
    required this.destination,
    required this.line,
    required this.lastUpdate,
  });

  LatLng get position => LatLng(lat, lng);

  factory Train.fromJson(Map<String, dynamic> json) {
    // Priorité aux clés standards 'latitude' et 'longitude'
    final latitude = _readDouble(json['latitude'] ?? json['lat']);
    final longitude =
        _readDouble(json['longitude'] ?? json['lon'] ?? json['lng']);

    return Train(
      id: (json['id_train'] ?? json['id'] ?? 'Unknown').toString(),
      lat: latitude,
      lng: longitude,
      speed: _readDouble(json['vitesse'] ?? json['speed']),
      lastStation: (json['derniere_gare'] ?? json['last_station'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      destination: (json['destination'] ?? '').toString(),
      line: (json['ligne'] ?? json['line'] ?? '').toString(),
      lastUpdate: DateTime.now(),
    );
  }

  static double _readDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim()) ?? 0.0;
    return 0.0;
  }

  Train copyWith({
    double? lat,
    double? lng,
    double? speed,
    String? lastStation,
    String? status,
    String? destination,
    String? line,
  }) {
    return Train(
      id: id,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      speed: speed ?? this.speed,
      lastStation: lastStation ?? this.lastStation,
      status: status ?? this.status,
      destination: destination ?? this.destination,
      line: line ?? this.line,
      lastUpdate: DateTime.now(),
    );
  }
}
