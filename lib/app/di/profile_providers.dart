import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/src/profile/presentation/profile_state.dart';
import 'package:revit_mobile/src/profile/presentation/profile_viewmodel.dart';

final profileVMProvider =
    NotifierProvider<ProfileViewModel, ProfileState>(
      () => ProfileViewModel(),
    );

