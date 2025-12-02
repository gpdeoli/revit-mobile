import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/city/widgets/city_select_search.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class GroupFiltersBottomSheet extends ConsumerStatefulWidget {
  const GroupFiltersBottomSheet({super.key});

  @override
  ConsumerState<GroupFiltersBottomSheet> createState() =>
      _GroupFiltersBottomSheetState();
}

class _GroupFiltersBottomSheetState
    extends ConsumerState<GroupFiltersBottomSheet> {
  Timer? _debounce;

  final _groupNameCtrl = TextEditingController();
  final _citySearchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _citySearchCtrl.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _groupNameCtrl.dispose();
    _citySearchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cities = ref.watch(
      groupsVMProvider.select((state) => state.suggestedCities),
    );
    final filters = ref.watch(
      groupsVMProvider.select((state) => state.filters),
    );

    if (_groupNameCtrl.text.isEmpty && filters.name != null) {
      _groupNameCtrl.text = filters.name ?? '';
    }

    City? initialCity;
    if (filters.cityId != null) {
      try {
        initialCity = cities.firstWhere((c) => c.id == filters.cityId);
      } catch (_) {
        initialCity = null;
      }
    }

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 16.h,
        left: 16.w,
        right: 16.w,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            TextInput(
              controller: _groupNameCtrl,
              onValueChanged: (value) => ref
                  .read(groupsVMProvider.notifier)
                  .setFilters(groupName: value.trim()),
              hintText: 'Honda Clube',
              labelText: "Nome",
            ),
            SizedBox(height: 16.h),

            CitySelectSearch(
              initialCity: initialCity,
              cities: cities,
              controller: _citySearchCtrl,
              onSelected: (id) =>
                  ref.read(groupsVMProvider.notifier).setFilters(city: id),
            ),
            SizedBox(height: 20.h),

            Text("Membro"),
            RadioGroup<bool>(
              groupValue: filters.isMember,
              onChanged: (value) => ref
                  .read(groupsVMProvider.notifier)
                  .setFilters(isMember: value),
              child: Column(
                children: [
                  ListTile(
                    title: const Text("Sim"),
                    leading: Radio<bool>(value: true),
                  ),
                  ListTile(
                    title: const Text("Não"),
                    leading: Radio<bool>(value: false),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10.h),
            Text("Privacidade"),
            RadioGroup<GroupVisibility>(
              groupValue: filters.visibility,
              onChanged: (value) => ref
                  .read(groupsVMProvider.notifier)
                  .setFilters(visibility: value),
              child: Column(
                children: [
                  ListTile(
                    title: const Text("Público"),
                    leading: Radio<GroupVisibility>(
                      value: GroupVisibility.public,
                    ),
                  ),
                  ListTile(
                    title: const Text("Privado"),
                    leading: Radio<GroupVisibility>(
                      value: GroupVisibility.private,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      ref.read(groupsVMProvider.notifier).resetFilters();
                      _groupNameCtrl.clear();
                      _citySearchCtrl.clear();
                    },
                    child: const Text("Limpar"),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.pop();
                      ref.read(groupsVMProvider.notifier).loadGroups(filters);
                    },
                    child: const Text("Aplicar"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () async {
      final query = _citySearchCtrl.text;
      if (query.length < 3) return;

      ref.read(groupsVMProvider.notifier).queryCities(query);
    });
  }
}
