import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/notification/data/datasources/notification_service.dart';
import 'package:revit_mobile/src/notification/data/repositories/remote_notification_repository.dart';
import 'package:revit_mobile/src/notification/domain/repositories/notification_repository.dart';
import 'package:revit_mobile/src/notification/presentation/notifications_state.dart';
import 'package:revit_mobile/src/notification/presentation/notifications_viewmodel.dart';

final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService(ref.read(apiClientProvider)),
);

final notificationRepositoryProvider = Provider<INotificationRepository>(
  (ref) => RemoteNotificationRepository(ref.read(notificationServiceProvider)),
);

final notificationsVMProvider =
    NotifierProvider.autoDispose<NotificationsViewModel, NotificationsState>(
      NotificationsViewModel.new,
    );
