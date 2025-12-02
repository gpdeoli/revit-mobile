import 'package:revit_mobile/src/group/domain/group.dart';

class GroupFilters {
  const GroupFilters({
    this.cityId,
    this.stateId,
    this.name,
    this.isMember,
    this.visibility = GroupVisibility.public,
    this.limit = 20,
    this.page = 1,
  });

  final int? cityId;
  final int? stateId;
  final String? name;
  final bool? isMember;
  final GroupVisibility visibility;

  final int page;
  final int limit;

  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {};

    if (cityId != null) {
      params['cityId'] = cityId.toString();
    }
    if (stateId != null) {
      params['stateId'] = stateId.toString();
    }
    if (name != null) {
      params['name'] = name;
    }
    if (isMember != null) {
      params['member'] = isMember.toString();
    }
    params['visibility'] = visibility.toString().split('.').last;
    params['limit'] = limit.toString();
    params['page'] = page.toString();

    return params;
  }

  GroupFilters copyWith({
    int? cityId,
    int? stateId,
    String? name,
    bool? isMember,
    GroupVisibility? visibility,
    int? page,
    int? limit,
  }) {
    return GroupFilters(
      cityId: cityId ?? this.cityId,
      stateId: stateId ?? this.stateId,
      name: name ?? this.name,
      isMember: isMember ?? this.isMember,
      visibility: visibility ?? this.visibility,
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }
}
