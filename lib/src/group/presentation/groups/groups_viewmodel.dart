// build the viewmodel of groups page
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/city/domain/input/get_cities_filters.dart';
import 'package:revit_mobile/src/group/domain/errors/get_groups_error.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/presentation/groups/groups_state.dart';

class GroupsViewModel extends Notifier<GroupsState> {
  late final _groupRepository = ref.read(groupRepositoryProvider);
  late final _cityRepository = ref.read(cityRepositoryProvider);

  @override
  GroupsState build() {
    Future.microtask(() => loadGroups(state.filters));
    return GroupsState();
  }

  Future<void> loadGroups(GroupFilters filters) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final result = await _groupRepository.fetchGroups(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          groups: response.groups,
          isLoading: false,
          totalPages: response.totalPages,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoading: false);
        _mapGetGroupsErrorToMessage(err);
      },
    );
  }

  Future<void> loadMoreGroups() async {
    final currentPage = state.filters.page;
    if (state.isLoadingMore || state.totalPages >= currentPage) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);
    final result = await _groupRepository.fetchGroups(
      state.filters.copyWith(page: currentPage + 1),
    );

    result.when(
      success: (response) {
        state = state.copyWith(
          filters: state.filters.copyWith(page: currentPage + 1),
          groups: [...state.groups, ...response.groups],
          isLoadingMore: false,
          totalPages: response.totalPages,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingMore: false);
        _mapGetGroupsErrorToMessage(err);
      },
    );
  }

  void _mapGetGroupsErrorToMessage(GetGroupsError error) {
    switch (error) {
      case GetGroupsError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case GetGroupsError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }

  void setFilters({
    int? city,
    String? groupName,
    bool? isMember,
    GroupVisibility? visibility,
  }) {
    final newFilters = state.filters.copyWith(
      cityId: city,
      name: groupName,
      isMember: isMember,
      visibility: visibility,
      page: 1,
    );

    state = state.copyWith(filters: newFilters);
  }

  void queryCities(String cityName) async {
    final result = await _cityRepository.fetchCities(
      GetCitiesFilters(name: cityName),
    );

    result.when(
      success: (cities) {
        state = state.copyWith(suggestedCities: cities);
      },
      failure: (_) {
        state = state.copyWith(suggestedCities: const []);
      },
    );
  }

  void resetFilters() => state = state.copyWith(filters: const GroupFilters());
}
