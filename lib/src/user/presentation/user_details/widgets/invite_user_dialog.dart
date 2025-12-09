import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/di/user_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/event/domain/responses/get_admin_events_response.dart';
import 'package:revit_mobile/src/group/domain/responses/get_admin_groups_response.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class InviteUserDialog extends ConsumerStatefulWidget {
  const InviteUserDialog({
    super.key,
    required this.userId,
  });

  final int userId;

  @override
  ConsumerState<InviteUserDialog> createState() => _InviteUserDialogState();
}

class _InviteUserDialogState extends ConsumerState<InviteUserDialog> {
  InviteType? _selectedType;
  List<AdminGroup> _groups = [];
  List<AdminEvent> _events = [];
  bool _isLoadingGroups = false;
  bool _isLoadingEvents = false;
  AdminGroup? _selectedGroup;
  AdminEvent? _selectedEvent;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _loadGroups() async {
    setState(() {
      _isLoadingGroups = true;
    });

    try {
      final groupService = ref.read(groupServiceProvider);
      final response = await groupService.fetchAdminGroups();
      setState(() {
        _groups = response.groups;
        _isLoadingGroups = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingGroups = false;
      });
      if (mounted) {
        CustomSnackbar.show(
          context,
          'Erro ao carregar grupos',
          isError: true,
        );
      }
    }
  }

  Future<void> _loadEvents() async {
    setState(() {
      _isLoadingEvents = true;
    });

    try {
      final eventRepository = ref.read(eventRepositoryProvider);
      final result = await eventRepository.fetchAdminEvents();
      result.when(
        success: (response) {
          setState(() {
            _events = response.events;
            _isLoadingEvents = false;
          });
        },
        failure: (_) {
          setState(() {
            _isLoadingEvents = false;
          });
          if (mounted) {
            CustomSnackbar.show(
              context,
              'Erro ao carregar eventos',
              isError: true,
            );
          }
        },
      );
    } catch (e) {
      setState(() {
        _isLoadingEvents = false;
      });
      if (mounted) {
        CustomSnackbar.show(
          context,
          'Erro ao carregar eventos',
          isError: true,
        );
      }
    }
  }

  Future<void> _handleInvite() async {
    if (_selectedType == InviteType.group && _selectedGroup == null) {
      CustomSnackbar.show(
        context,
        'Selecione um grupo',
        isWarning: true,
      );
      return;
    }

    if (_selectedType == InviteType.event && _selectedEvent == null) {
      CustomSnackbar.show(
        context,
        'Selecione um evento',
        isWarning: true,
      );
      return;
    }

    final userRepository = ref.read(userRepositoryProvider);

    if (_selectedType == InviteType.group) {
      final result = await userRepository.inviteUserToGroup(
        _selectedGroup!.id,
        widget.userId,
      );

      if (!mounted) return;

      result.when(
        success: (_) {
          CustomSnackbar.show(
            context,
            'Convite enviado com sucesso!',
            isError: false,
          );
          Navigator.of(context).pop();
        },
        failure: (_) {
          CustomSnackbar.show(
            context,
            'Erro ao enviar convite',
            isError: true,
          );
        },
      );
    } else {
      final result = await userRepository.inviteUserToEvent(
        _selectedEvent!.id,
        widget.userId,
      );

      if (!mounted) return;

      result.when(
        success: (_) {
          CustomSnackbar.show(
            context,
            'Convite enviado com sucesso!',
            isError: false,
          );
          Navigator.of(context).pop();
        },
        failure: (_) {
          CustomSnackbar.show(
            context,
            'Erro ao enviar convite',
            isError: true,
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        constraints: BoxConstraints(maxHeight: 600.h),
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Convidar Usuário',
              style: GoogleFonts.inter(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Selecione o tipo de convite:',
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _TypeSelector(
                    type: InviteType.group,
                    label: 'Grupo',
                    icon: Icons.group,
                    isSelected: _selectedType == InviteType.group,
                    onTap: () {
                      setState(() {
                        _selectedType = InviteType.group;
                        _selectedGroup = null;
                        _selectedEvent = null;
                      });
                      _loadGroups();
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _TypeSelector(
                    type: InviteType.event,
                    label: 'Evento',
                    icon: Icons.event,
                    isSelected: _selectedType == InviteType.event,
                    onTap: () {
                      setState(() {
                        _selectedType = InviteType.event;
                        _selectedGroup = null;
                        _selectedEvent = null;
                      });
                      _loadEvents();
                    },
                  ),
                ),
              ],
            ),
            if (_selectedType != null) ...[
              SizedBox(height: 24.h),
              Text(
                _selectedType == InviteType.group
                    ? 'Selecione um grupo:'
                    : 'Selecione um evento:',
                style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 16.h),
              Expanded(
                child: _selectedType == InviteType.group
                    ? _buildGroupsList()
                    : _buildEventsList(),
              ),
            ],
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancelar'),
                ),
                SizedBox(width: 8.w),
                ElevatedButton(
                  onPressed: _handleInvite,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange500,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Convidar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupsList() {
    final colorScheme = Theme.of(context).colorScheme;

    if (_isLoadingGroups) {
      return Center(
        child: CircularProgressIndicator(color: colorScheme.primary),
      );
    }

    if (_groups.isEmpty) {
      return Center(
        child: Text(
          'Nenhum grupo encontrado',
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            color: colorScheme.onSurface.withAlpha(153),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: _groups.length,
      itemBuilder: (context, index) {
        final group = _groups[index];
        final isSelected = _selectedGroup?.id == group.id;

        return InkWell(
          onTap: () {
            setState(() {
              _selectedGroup = group;
            });
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 8.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.orange500.withAlpha(26)
                  : colorScheme.surface,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: isSelected
                    ? AppColors.orange500
                    : colorScheme.onSurface.withAlpha(26),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.group,
                  color: isSelected
                      ? AppColors.orange500
                      : colorScheme.onSurface.withAlpha(179),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    group.name,
                    style: GoogleFonts.inter(
                      fontSize: 16.sp,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: AppColors.orange500,
                    size: 20.sp,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEventsList() {
    final colorScheme = Theme.of(context).colorScheme;
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    if (_isLoadingEvents) {
      return Center(
        child: CircularProgressIndicator(color: colorScheme.primary),
      );
    }

    if (_events.isEmpty) {
      return Center(
        child: Text(
          'Nenhum evento encontrado',
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            color: colorScheme.onSurface.withAlpha(153),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: _events.length,
      itemBuilder: (context, index) {
        final event = _events[index];
        final isSelected = _selectedEvent?.id == event.id;

        return InkWell(
          onTap: () {
            setState(() {
              _selectedEvent = event;
            });
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 8.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.orange500.withAlpha(26)
                  : colorScheme.surface,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: isSelected
                    ? AppColors.orange500
                    : colorScheme.onSurface.withAlpha(26),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.event,
                  color: isSelected
                      ? AppColors.orange500
                      : colorScheme.onSurface.withAlpha(179),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.name,
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        dateFormat.format(event.date),
                        style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          color: colorScheme.onSurface.withAlpha(153),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: AppColors.orange500,
                    size: 20.sp,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TypeSelector extends StatelessWidget {
  const _TypeSelector({
    required this.type,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final InviteType type;
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.orange500.withAlpha(26)
              : colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? AppColors.orange500
                : colorScheme.onSurface.withAlpha(26),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppColors.orange500
                  : colorScheme.onSurface.withAlpha(179),
              size: 32.sp,
            ),
            SizedBox(height: 8.h),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum InviteType { group, event }

