import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/city/widgets/city_select_search.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class EventFiltersBottomSheet extends ConsumerStatefulWidget {
  const EventFiltersBottomSheet({super.key});

  @override
  ConsumerState<EventFiltersBottomSheet> createState() =>
      _EventFiltersBottomSheetState();
}

class _EventFiltersBottomSheetState
    extends ConsumerState<EventFiltersBottomSheet> {
  Timer? _debounce;

  final _eventNameCtrl = TextEditingController();
  final _citySearchCtrl = TextEditingController();
  final _fromDateCtrl = TextEditingController();
  final _toDateCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _citySearchCtrl.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _eventNameCtrl.dispose();
    _citySearchCtrl.dispose();
    _fromDateCtrl.dispose();
    _toDateCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cities = ref.watch(
      eventsVMProvider.select((state) => state.suggestedCities),
    );
    final filters = ref.watch(
      eventsVMProvider.select((state) => state.filters),
    );

    if (_eventNameCtrl.text.isEmpty && filters.name != null) {
      _eventNameCtrl.text = filters.name ?? '';
    }

    if (_fromDateCtrl.text.isEmpty && filters.fromDate != null) {
      _fromDateCtrl.text = DateFormat('dd-MM-yyyy').format(filters.fromDate!);
    }

    if (_toDateCtrl.text.isEmpty && filters.toDate != null) {
      _toDateCtrl.text = DateFormat('dd-MM-yyyy').format(filters.toDate!);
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
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _eventNameCtrl,
              builder: (context, value, _) => TextInput(
                controller: _eventNameCtrl,
                onValueChanged: (value) => ref
                    .read(eventsVMProvider.notifier)
                    .setFilters(
                      name: value.trim().isEmpty ? null : value.trim(),
                    ),
                hintText: 'Nome do evento',
                labelText: "Nome",
                suffixIcon: value.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _eventNameCtrl.clear();
                          ref
                              .read(eventsVMProvider.notifier)
                              .setFilters(name: null);
                        },
                        icon: const Icon(Icons.clear),
                      )
                    : null,
              ),
            ),
            SizedBox(height: 16.h),

            CitySelectSearch(
              initialCity: initialCity,
              cities: cities,
              controller: _citySearchCtrl,
              onSelected: (id) =>
                  ref.read(eventsVMProvider.notifier).setFilters(cityId: id),
            ),
            SizedBox(height: 16.h),

            Row(
              children: [
                Expanded(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _fromDateCtrl,
                    builder: (context, value, _) => TextInput(
                      controller: _fromDateCtrl,
                      readOnly: true,
                      labelText: "Data inicial",
                      hintText: "dd-MM-yyyy",
                      prefixIcon: IconButton(
                        onPressed: () => _selectInitialDate(
                          context,
                          _fromDateCtrl,
                          filters.fromDate,
                          (date) => ref
                              .read(eventsVMProvider.notifier)
                              .setFilters(fromDate: date),
                        ),
                        icon: const Icon(Icons.calendar_today_outlined),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _toDateCtrl,
                    builder: (context, value, _) => TextInput(
                      controller: _toDateCtrl,
                      readOnly: true,
                      labelText: "Data final",
                      hintText: "dd-MM-yyyy",
                      prefixIcon: IconButton(
                        onPressed: () => _selectFinalDate(
                          context,
                          _toDateCtrl,
                          (date) => ref
                              .read(eventsVMProvider.notifier)
                              .setFilters(toDate: date),
                          firstDate: filters.fromDate,
                        ),
                        icon: const Icon(Icons.calendar_today_outlined),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),

            const Text("Tipo de membro"),
            RadioGroup<MemberType?>(
              groupValue: filters.type,
              onChanged: (value) =>
                  ref.read(eventsVMProvider.notifier).setFilters(type: value),
              child: Column(
                children: [
                  RadioListTile<MemberType?>(
                    title: const Text("Todos"),
                    value: null,
                  ),
                  RadioListTile<MemberType?>(
                    title: const Text("Dono"),
                    value: MemberType.owner,
                  ),
                  RadioListTile<MemberType?>(
                    title: const Text("Admin"),
                    value: MemberType.admin,
                  ),
                  RadioListTile<MemberType?>(
                    title: const Text("Membro"),
                    value: MemberType.member,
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
                      ref.read(eventsVMProvider.notifier).resetFilters();
                      _eventNameCtrl.clear();
                      _citySearchCtrl.clear();
                      _fromDateCtrl.clear();
                      _toDateCtrl.clear();
                    },
                    child: const Text("Limpar"),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.pop();
                      ref.read(eventsVMProvider.notifier).loadEvents();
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

      ref.read(eventsVMProvider.notifier).queryCities(query);
    });
  }

  Future<void> _selectInitialDate(
    BuildContext context,
    TextEditingController controller,
    DateTime? initialDate,
    ValueChanged<DateTime?> onDateSelected,
  ) async {
    final datePicked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (datePicked != null) {
      controller.text = DateFormat('dd-MM-yyyy').format(datePicked);
      onDateSelected(datePicked);
    }
  }

  Future<void> _selectFinalDate(
    BuildContext context,
    TextEditingController controller,
    ValueChanged<DateTime?> onDateSelected, {
    DateTime? firstDate,
  }) async {
    final datePicked = await showDatePicker(
      context: context,
      initialDate: firstDate,
      firstDate: firstDate ?? DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (datePicked != null) {
      controller.text = DateFormat('dd-MM-yyyy').format(datePicked);
      onDateSelected(datePicked);
    }
  }
}
