class EventGroup {
  const EventGroup({required this.name, required this.groupMainPhoto});

  final String name;
  final String? groupMainPhoto;

  factory EventGroup.fromJson(Map<String, dynamic> json) {
    return EventGroup(
      name: json['name'] as String? ?? '',
      groupMainPhoto: json['groupMainPhoto'] as String?,
    );
  }
}
