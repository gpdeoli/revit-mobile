import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class DateTimeInput extends StatelessWidget {
  const DateTimeInput({
    super.key,
    required this.date,
    required this.onDateSelected,
    required this.validator,
    this.cursorColor,
  });

  final DateTime? date;
  final ValueChanged<DateTime?> onDateSelected;
  final String? Function(DateTime?) validator;
  final Color? cursorColor;

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(
      text: date != null ? _formatDateTime(date!) : '',
    );

    return TextInput(
      controller: controller,
      readOnly: true,
      cursorColor: cursorColor,
      labelText: "Data e Horário",
      hintText: "Selecione a data e horário",
      prefixIcon: IconButton(
        icon: Icon(Icons.calendar_today),
        onPressed: () => _selectDateTime(context),
      ),
      validator: (_) => validator(date),
    );
  }

  Future<void> _selectDateTime(BuildContext context) async {
    final now = DateTime.now();
    final initialDate = date != null
        ? date!.subtract(const Duration(hours: 3))
        : now;

    final datePicked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: now,
      lastDate: DateTime(now.year + 10),
    );

    if (datePicked == null) return;

    final timePicked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initialDate),
    );

    if (timePicked == null) return;

    final selectedDateTime = DateTime.utc(
      datePicked.year,
      datePicked.month,
      datePicked.day,
      timePicked.hour,
      timePicked.minute,
    ).add(const Duration(hours: 3));

    onDateSelected(selectedDateTime);
  }

  String _formatDateTime(DateTime date) {
    final displayDate = date.subtract(const Duration(hours: 3));
    return DateFormat('dd/MM/yyyy HH:mm').format(displayDate);
  }
}
