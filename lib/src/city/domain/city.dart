class City {
  final int id;
  final String name;
  final String stateName;
  final String countryName;

  City({
    required this.id,
    required this.name,
    required this.stateName,
    required this.countryName,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['cityId'] as int,
      name: json['cityName'] as String,
      stateName: json['stateName'] as String,
      countryName: json['countryName'] as String,
    );
  }
}
