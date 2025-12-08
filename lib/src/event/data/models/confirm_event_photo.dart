class ConfirmEventPhoto {
  final String? photoKey;
  final int eventId;

  ConfirmEventPhoto({this.photoKey, required this.eventId});

  Map<String, dynamic> toJson() {
    return {if (photoKey != null) 'key': photoKey};
  }
}
