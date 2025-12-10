import 'package:flutter/material.dart';
import 'package:revit_mobile/src/city/domain/city.dart';

class CitySelect extends StatelessWidget {
  const CitySelect({
    super.key,
    required this.cities,
    required this.selectedCityId,
    required this.onSelected,
    required this.validator,
    this.cursorColor,
  });

  final List<City> cities;
  final int? selectedCityId;
  final ValueChanged<int?> onSelected;
  final String? Function(int?) validator;
  final Color? cursorColor;

  @override
  Widget build(BuildContext context) {
    final validCityId =
        selectedCityId != null &&
            cities.any((city) => city.id == selectedCityId)
        ? selectedCityId
        : null;

    return DropdownButtonFormField<int>(
      initialValue: validCityId,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: "Confirme a cidade",
        hintText: "Selecione a cidade",
        border: OutlineInputBorder(),
      ),
      items: cities.map((city) {
        return DropdownMenuItem<int>(
          value: city.id,
          child: Text(
            "${city.name}, ${city.stateName} - ${city.countryName}",
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
      selectedItemBuilder: (context) {
        return cities.map((city) {
          return Text(
            "${city.name}, ${city.stateName} - ${city.countryName}",
            overflow: TextOverflow.ellipsis,
          );
        }).toList();
      },
      onChanged: onSelected,
      validator: (_) => validator(validCityId),
    );
  }
}
