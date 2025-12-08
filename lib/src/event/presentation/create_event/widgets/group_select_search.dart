import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/src/group/domain/responses/get_admin_groups_response.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class GroupSelectSearch extends ConsumerStatefulWidget {
  const GroupSelectSearch({
    super.key,
    required this.controller,
    required this.groups,
    required this.selectedGroup,
    required this.onQueryChanged,
    required this.onSelected,
    this.cursorColor,
  });

  final TextEditingController controller;
  final List<AdminGroup> groups;
  final AdminGroup? selectedGroup;
  final ValueChanged<String?> onQueryChanged;
  final ValueChanged<int?> onSelected;
  final Color? cursorColor;

  @override
  ConsumerState<GroupSelectSearch> createState() => _GroupSelectSearchState();
}

class _GroupSelectSearchState extends ConsumerState<GroupSelectSearch> {
  final focusNode = FocusNode();

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<AdminGroup>(
      textEditingController: widget.controller,
      focusNode: focusNode,
      displayStringForOption: (g) => g.name,
      optionsBuilder: (value) {
        return widget.groups;
      },
      onSelected: (group) {
        widget.onSelected(group.id);
      },
      fieldViewBuilder: (context, controller, _, __) => TextInput(
        controller: controller,
        focusNode: focusNode,
        labelText: 'Grupo (Opcional)',
        hintText: 'Buscar grupo',
        cursorColor: widget.cursorColor,
        onValueChanged: widget.onQueryChanged,
      ),
      optionsViewBuilder: (context, onSelected, options) {
        if (options.isEmpty) return SizedBox.shrink();
        return Material(
          elevation: 4,
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            separatorBuilder: (_, __) => Divider(height: 1.h, thickness: 0),
            itemCount: options.length,
            itemBuilder: (_, i) {
              final group = options.elementAt(i);
              return ListTile(
                title: Text(group.name),
                onTap: () => onSelected(group),
              );
            },
          ),
        );
      },
    );
  }
}
