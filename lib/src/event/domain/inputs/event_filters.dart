import 'package:revit_mobile/src/group/domain/group.dart';

class EventFilters {
  const EventFilters({
    this.latitude,
    this.longitude,
    this.name,
    this.fromDate,
    this.toDate,
    this.cityId,
    this.type,
    this.limit = 10,
    this.page = 1,
  });

  final double? latitude;
  final double? longitude;
  final String? name;
  final DateTime? fromDate;
  final DateTime? toDate;
  final int? cityId;
  final MemberType? type;
  final int limit;
  final int page;

  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {};

    if (latitude != null) {
      params['latitude'] = latitude.toString();
    }
    if (longitude != null) {
      params['longitude'] = longitude.toString();
    }
    if (name != null && name!.isNotEmpty) {
      params['name'] = name;
    }
    if (fromDate != null) {
      params['fromDate'] = fromDate!.toIso8601String().split('T')[0];
    }
    if (toDate != null) {
      params['toDate'] = toDate!.toIso8601String().split('T')[0];
    }
    if (cityId != null) {
      params['cityId'] = cityId.toString();
    }
    if (type != null) {
      params['type'] = type.toString().split('.').last;
    }
    params['limit'] = limit.toString();
    params['page'] = page.toString();

    return params;
  }

  EventFilters copyWith({
    double? latitude,
    double? longitude,
    String? name,
    DateTime? fromDate,
    DateTime? toDate,
    int? cityId,
    MemberType? type,
    int? limit,
    int? page,
  }) {
    return EventFilters(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      name: name ?? this.name,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      cityId: cityId ?? this.cityId,
      type: type ?? this.type,
      limit: limit ?? this.limit,
      page: page ?? this.page,
    );
  }
}
