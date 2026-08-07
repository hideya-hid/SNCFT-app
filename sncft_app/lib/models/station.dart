class Station {
  final String id;
  final String name;
  final String nameAr;
  final double lat;
  final double lng;
  final bool isTerminus;

  Station({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.lat,
    required this.lng,
    this.isTerminus = false,
  });

  factory Station.fromJson(Map<String, dynamic> json) {
    return Station(
      id: json['id'],
      name: json['name'],
      nameAr: json['nameAr'] ?? '',
      lat: json['lat'].toDouble(),
      lng: json['lng'].toDouble(),
      isTerminus: json['isTerminus'] ?? false,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Station && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
