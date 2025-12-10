import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/event/presentation/create_event/widgets/address_input.dart';
import 'package:revit_mobile/src/event/presentation/create_event/widgets/city_select.dart';
import 'package:revit_mobile/src/event/presentation/create_event/widgets/date_time_input.dart';
import 'package:revit_mobile/src/event/presentation/create_event/widgets/group_select_search.dart';
import 'package:revit_mobile/src/event/presentation/create_event/widgets/location_map_picker.dart';
import 'package:revit_mobile/src/group/presentation/create_group/widgets/image_input.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/custom_switch.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class CreateEventFormPage extends ConsumerStatefulWidget {
  const CreateEventFormPage({super.key});

  @override
  ConsumerState<CreateEventFormPage> createState() => _CreateEventFormState();
}

class _CreateEventFormState extends ConsumerState<CreateEventFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _groupCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descriptionCtrl.dispose();
    _addressCtrl.dispose();
    _groupCtrl.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    ref.read(createEventVMProvider.notifier).createEvent(context);
  }

  void _showSnackBar(BuildContext context, String? error) {
    if (error != null) {
      CustomSnackbar.show(context, error, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final state = ref.watch(createEventVMProvider);
    final canSubmit = state.isFormValid && !state.isLoading;

    ref.listen<String?>(
      createEventVMProvider.select((vm) => vm.errorCreatingEventMessage),
      (previousError, newError) {
        if (newError != null && previousError != newError) {
          _showSnackBar(context, newError);
        }
      },
    );

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 4.h,
              children: [
                SafeArea(
                  bottom: false,
                  child: Container(
                    height: 56.h,
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Row(
                      spacing: 12.w,
                      children: [
                        IconButton(
                          onPressed: context.pop,
                          icon: Icon(Icons.arrow_back),
                        ),
                        Text(
                          "Criar Evento",
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: state.isLoading
                      ? LinearProgressIndicator(
                          backgroundColor: themeExtension?.eventRelatedColor,
                        )
                      : SizedBox(height: 4.h),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 16.w,
                  right: 16.w,
                  top: 8.h,
                  bottom: 24.h,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    spacing: 25.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextInput(
                        controller: _nameCtrl,
                        cursorColor: themeExtension?.eventRelatedColor,
                        labelText: "Nome",
                        hintText: "Encontro de Carros",
                        onValueChanged: ref
                            .read(createEventVMProvider.notifier)
                            .setName,
                        validator: ref
                            .read(createEventVMProvider.notifier)
                            .validateName,
                      ),
                      TextInput(
                        controller: _descriptionCtrl,
                        maxLines: 3,
                        cursorColor: themeExtension?.eventRelatedColor,
                        labelText: "Descrição",
                        hintText: "Descrição do evento",
                        onValueChanged: ref
                            .read(createEventVMProvider.notifier)
                            .setDescription,
                        validator: ref
                            .read(createEventVMProvider.notifier)
                            .validateDescription,
                      ),
                      DateTimeInput(
                        date: state.date,
                        onDateSelected: (date) => ref
                            .read(createEventVMProvider.notifier)
                            .setDate(date),
                        validator: ref
                            .read(createEventVMProvider.notifier)
                            .validateDate,
                        cursorColor: themeExtension?.eventRelatedColor,
                      ),
                      AddressInput(
                        controller: _addressCtrl,
                        selectedPlace: state.selectedPlace,
                        suggestions: state.placeSuggestions,
                        onQueryChanged: (query) => ref
                            .read(createEventVMProvider.notifier)
                            .setAddressQuery(query),
                        onPlaceSelected: (place) => ref
                            .read(createEventVMProvider.notifier)
                            .setSelectedPlace(place),
                        cursorColor: themeExtension?.eventRelatedColor,
                      ),
                      if (state.selectedPlace?.latitude != null &&
                          state.selectedPlace?.longitude != null)
                        LocationMapPicker(
                          latitude: state.selectedPlace!.latitude,
                          longitude: state.selectedPlace!.longitude,
                          onCoordinatesSelected: (lat, lng) => ref
                              .read(createEventVMProvider.notifier)
                              .setCoordinatesFromMap(lat, lng),
                        ),
                      if (state.nearbyCities.isNotEmpty)
                        CitySelect(
                          cities: state.nearbyCities,
                          selectedCityId: state.cityId,
                          onSelected: (cityId) => ref
                              .read(createEventVMProvider.notifier)
                              .setSelectedCity(cityId),
                          validator: ref
                              .read(createEventVMProvider.notifier)
                              .validateCity,
                          cursorColor: themeExtension?.eventRelatedColor,
                        ),
                      CustomSwitch(
                        label: 'Evento privado',
                        value: state.visibility == EventVisibility.private,
                        onChanged: (v) => ref
                            .read(createEventVMProvider.notifier)
                            .setVisibility(v),
                        activeThumbColor: Colors.white,
                        activeTrackColor: themeExtension?.eventRelatedColor,
                      ),
                      GroupSelectSearch(
                        controller: _groupCtrl,
                        groups: state.suggestedGroups,
                        selectedGroup: state.selectedGroup,
                        onQueryChanged: (query) => ref
                            .read(createEventVMProvider.notifier)
                            .setGroupQuery(query),
                        onSelected: (groupId) => ref
                            .read(createEventVMProvider.notifier)
                            .setSelectedGroup(groupId),
                        cursorColor: themeExtension?.eventRelatedColor,
                      ),
                      Text("Foto do Evento (Opcional)"),
                      ImageInput(
                        onTap: () =>
                            ref.read(createEventVMProvider.notifier).setPhoto(),
                        onRemove: state.photoImage != null
                            ? () => ref
                                  .read(createEventVMProvider.notifier)
                                  .removePhoto()
                            : null,
                        label: "Toque para selecionar a foto",
                        image: state.photoImage,
                      ),
                      SizedBox(
                        height: 40.h,
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeExtension?.eventRelatedColor,
                            foregroundColor:
                                themeExtension?.onEventRelatedColor,
                          ),
                          onPressed: canSubmit ? () => _submit(context) : null,
                          child: const Text("Criar Evento"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
