import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class CitySelectSearch extends ConsumerStatefulWidget {
  final List<City> cities;
  final void Function(int? id) onSelected;
  final City? initialCity;
  final TextEditingController controller;
  final Color? cursorColor;

  const CitySelectSearch({
    super.key,
    required this.cities,
    required this.onSelected,
    this.initialCity,
    required this.controller,
    this.cursorColor,
  });

  @override
  ConsumerState createState() => _CitySelectSearchState();
}

class _CitySelectSearchState extends ConsumerState<CitySelectSearch> {
  final focusNode = FocusNode();
  City? selected;

  @override
  void initState() {
    super.initState();
    if (widget.initialCity != null) {
      widget.controller.text = widget.initialCity?.name ?? '';
    }
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.initialCity != null && selected == null) {
      widget.controller.text = widget.initialCity?.name ?? '';
      selected = widget.initialCity;
    }

    return RawAutocomplete<City>(
      textEditingController: widget.controller,
      focusNode: focusNode,
      displayStringForOption: (c) => c.name,
      optionsBuilder: (value) {
        final query = value.text.toLowerCase();
        if (query.length < 3) {
          return const [];
        }
        return widget.cities;
      },
      onSelected: (city) => widget.onSelected(city.id),
      fieldViewBuilder: (context, controller, _, _) => TextInput(
        controller: controller,
        focusNode: focusNode,
        labelText: 'Cidade',
        hintText: 'Curitiba',
        cursorColor: widget.cursorColor,
      ),
      optionsViewBuilder: (context, onSelected, options) {
        return Material(
          elevation: 4,
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            separatorBuilder: (_, __) => Divider(height: 0.5.h, thickness: 0),
            itemCount: options.length,
            itemBuilder: (_, i) {
              final city = options.elementAt(i);
              return ListTile(
                title: Text(
                  "${city.name}, ${city.stateName} - ${city.countryName}",
                ),
                onTap: () => onSelected(city),
              );
            },
          ),
        );
      },
    );
  }
}
