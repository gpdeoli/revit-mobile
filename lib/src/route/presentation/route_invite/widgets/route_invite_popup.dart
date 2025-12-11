import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/maps/domain/route_invite.dart';

class RouteInvitePopup extends StatefulWidget {
  const RouteInvitePopup({
    super.key,
    required this.routeInvite,
    required this.onAccept,
    required this.onDecline,
    required this.onDismiss,
  });

  final RouteInvite routeInvite;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback onDismiss;

  @override
  State<RouteInvitePopup> createState() => _RouteInvitePopupState();
}

class _RouteInvitePopupState extends State<RouteInvitePopup> {
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();
    // Auto-dismiss após 30 segundos
    _dismissTimer = Timer(const Duration(seconds: 30), () {
      if (mounted) {
        widget.onDismiss();
      }
    });
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(51),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header laranja
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppColors.orange500,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                ),
                child: Text(
                  'Convite de rota de ${widget.routeInvite.inviter.inviterName}',
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              // Conteúdo
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    // Imagem do carro/ícone
                    Container(
                      width: 60.r,
                      height: 60.r,
                      decoration: BoxDecoration(
                        color: AppColors.orange500.withAlpha(26),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        Icons.directions_car,
                        size: 32.sp,
                        color: AppColors.orange500,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Ícone de localização
                    Icon(
                      Icons.location_on,
                      size: 32.sp,
                      color: Colors.red,
                    ),
                    SizedBox(width: 8.w),
                    // Texto do destino
                    Expanded(
                      child: Text(
                        'Destino da rota',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Botões
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.w),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _dismissTimer?.cancel();
                          widget.onDecline();
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          side: BorderSide(color: colorScheme.onSurface),
                        ),
                        child: Text(
                          'Recusar',
                          style: GoogleFonts.inter(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _dismissTimer?.cancel();
                          widget.onAccept();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.orange500,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                        ),
                        child: Text(
                          'Aceitar',
                          style: GoogleFonts.inter(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


