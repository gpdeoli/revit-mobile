class UserEvent {
  const UserEvent({
    required this.id,
    required this.name,
    this.eventPhotoUrl,
  });

  final int id;
  final String name;
  final String? eventPhotoUrl;

  factory UserEvent.fromJson(Map<String, dynamic> json) {
    return UserEvent(
      id: json['id'] as int,
      name: json['name'] as String,
      eventPhotoUrl: json['eventPhotoUrl'] as String?,
    );
  }
}

