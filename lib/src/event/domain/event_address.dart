class EventAddress {
  const EventAddress({
    required this.id,
    required this.name,
    required this.stateName,
    required this.countryName,
  });

  final int id;
  final String name;
  final String stateName;
  final String countryName;

  factory EventAddress.fromJson(Map<String, dynamic> json) {
    return EventAddress(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      stateName: json['stateName'] as String? ?? '',
      countryName: json['countryName'] as String? ?? '',
    );
  }

  String get fullAddress => '$name, $stateName, $countryName';
}
