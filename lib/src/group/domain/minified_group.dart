import 'package:revit_mobile/src/group/domain/group.dart';

class MinifiedGroup {
  final int id;
  final String name;
  final String? bannerUrl;
  final String? mainPhotoUrl;
  final MemberType? memberType;
  final int totalMembers;

  MinifiedGroup({
    required this.id,
    required this.name,
    this.bannerUrl,
    this.mainPhotoUrl,
    required this.memberType,
    required this.totalMembers,
  });

  factory MinifiedGroup.fromJson(Map<String, dynamic> json) {
    final memberTypeJson = json['memberType'];
    MemberType? memberType;

    if (memberTypeJson != null) {
      try {
        memberType = MemberType.values.firstWhere(
          (e) => e.toString() == 'MemberType.$memberTypeJson',
        );
      } catch (_) {
        // If memberType value doesn't match any enum, return null
        memberType = null;
      }
    }

    return MinifiedGroup(
      id: json['id'] as int,
      name: json['name'] as String,
      bannerUrl: json['banner'] as String?,
      mainPhotoUrl: json['mainPhoto'] as String?,
      memberType: memberType,
      totalMembers: json['totalMembers'] as int,
    );
  }
}
