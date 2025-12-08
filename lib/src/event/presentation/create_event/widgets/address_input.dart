import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class AddressInput extends ConsumerStatefulWidget {
  const AddressInput({
    super.key,
    required this.controller,
    required this.selectedPlace,
    required this.suggestions,
    required this.onQueryChanged,
    required this.onPlaceSelected,
    this.cursorColor,
  });

  final TextEditingController controller;
  final Place? selectedPlace;
  final List<Place> suggestions;
  final ValueChanged<String?> onQueryChanged;
  final ValueChanged<Place> onPlaceSelected;
  final Color? cursorColor;

  @override
  ConsumerState<AddressInput> createState() => _AddressInputState();
}

class _AddressInputState extends ConsumerState<AddressInput> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextInput(
          controller: widget.controller,
          cursorColor: widget.cursorColor,
          labelText: "Endereço",
          hintText: "Digite o endereço do evento",
          prefixIcon: Icon(Icons.location_on),
          onValueChanged: widget.onQueryChanged,
        ),
        if (widget.suggestions.isNotEmpty)
          Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              separatorBuilder: (_, __) => Divider(height: 0.5.h, thickness: 0),
              itemCount: widget.suggestions.length,
              itemBuilder: (context, index) {
                final place = widget.suggestions[index];
                return ListTile(
                  title: Text(place.fullAddress ?? place.name),
                  onTap: () {
                    widget.controller.text = place.fullAddress ?? place.name;
                    widget.onPlaceSelected(place);
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}
