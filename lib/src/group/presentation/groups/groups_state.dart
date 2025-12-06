import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/domain/minified_group.dart';

class GroupsState {
  const GroupsState({
    this.groups = const [],
    this.filters = const GroupFilters(),
    this.isLoading = false,
    this.isLoadingMore = false,
    this.totalPages = 1,
    this.errorMessage,
    this.suggestedCities = const [],
  });

  final List<MinifiedGroup> groups;
  final int totalPages;
  final GroupFilters filters;
  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;
  final List<City> suggestedCities;

  GroupsState copyWith({
    List<MinifiedGroup>? groups,
    GroupFilters? filters,
    bool? isLoading,
    int? totalPages,
    bool? isLoadingMore,
    String? errorMessage,
    List<City>? suggestedCities,
  }) {
    return GroupsState(
      groups: groups ?? this.groups,
      filters: filters ?? this.filters,
      isLoading: isLoading ?? this.isLoading,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage ?? this.errorMessage,
      suggestedCities: suggestedCities ?? this.suggestedCities,
    );
  }
}
