import 'dart:io';

import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/group/data/datasources/group_service.dart';
import 'package:revit_mobile/src/group/domain/errors/create_group_error.dart';
import 'package:revit_mobile/src/group/domain/errors/get_groups_error.dart';
import 'package:revit_mobile/src/group/domain/errors/get_members_error.dart';
import 'package:revit_mobile/src/group/domain/errors/join_leave_group_error.dart';
import 'package:revit_mobile/src/group/domain/errors/remove_member_error.dart';
import 'package:revit_mobile/src/group/domain/inputs/members_filters.dart';
import 'package:revit_mobile/src/group/domain/responses/get_groups_response.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/domain/repositories/group_repository.dart';
import 'package:revit_mobile/src/group/domain/responses/get_members_response.dart';
import 'package:revit_mobile/src/shared/datasource/s3_service.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteGroupRepository implements IGroupRepository {
  final GroupService _groupService;
  final S3Service _s3Service;

  const RemoteGroupRepository(this._groupService, this._s3Service);

  @override
  Future<Result<GetGroupsResponse, GetGroupsError>> fetchGroups(
    GroupFilters filters,
  ) async {
    try {
      final groups = await _groupService.fetchGroups(filters);
      return Result.success(groups);
    } on RequestException catch (_) {
      return Result.failure(GetGroupsError.serverError);
    } catch (_) {
      return Result.failure(GetGroupsError.unknown);
    }
  }

  @override
  Future<Result<Group, GetGroupsError>> fetchGroupDetails(int groupId) async {
    try {
      final group = await _groupService.fetchGroupDetails(groupId);
      return Result.success(group);
    } on RequestException catch (_) {
      return Result.failure(GetGroupsError.serverError);
    } catch (_) {
      return Result.failure(GetGroupsError.unknown);
    }
  }

  @override
  Future<Result<void, CreateGroupError>> createGroup(
    CreateGroupData data,
  ) async {
    try {
      final response = await _groupService.createGroup(data);

      final bannerPresignedUrl = response.presignedBannerUrl;
      final mainPhotoPresignedUrl = response.presignedMainPhotoUrl;

      Future<bool> bannerOperation = _uploadBannerImage(
        url: bannerPresignedUrl,
        file: data.bannerImage,
        mimeType: data.bannerContentType?.mimeType,
      );
      Future<bool> mainPhotoOperation = _uploadMainPhotoImage(
        url: mainPhotoPresignedUrl,
        file: data.mainPhotoImage,
        mimeType: data.mainPhotoContentType?.mimeType,
      );

      final results = await Future.wait([bannerOperation, mainPhotoOperation]);

      final allSuccessful = results.every((result) => result);
      if (!allSuccessful) {
        return Result.failure(CreateGroupError.imagesNotUploaded);
      }

      try {
        final confirmGroupPhotosData = response.toConfirmGroupPhotos();
        await _groupService.confirmNewGroupPhotos(confirmGroupPhotosData);
      } catch (err) {
        return Result.failure(CreateGroupError.imagesNotUploaded);
      }

      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(CreateGroupError.serverError);
    } catch (_) {
      return Result.failure(CreateGroupError.unknown);
    }
  }

  Future<bool> _uploadBannerImage({
    required String? url,
    required File? file,
    required String? mimeType,
  }) async {
    final shouldPutBanner = url != null && file != null && mimeType != null;

    if (!shouldPutBanner) return true;

    return _s3Service.uploadPresignedUrl(
      url: url,
      file: file,
      mimeType: mimeType,
    );
  }

  Future<bool> _uploadMainPhotoImage({
    required String? url,
    required File? file,
    required String? mimeType,
  }) async {
    final shouldPutMainPhoto = url != null && file != null && mimeType != null;

    if (!shouldPutMainPhoto) {
      return true;
    }

    return _s3Service.uploadPresignedUrl(
      url: url,
      file: file,
      mimeType: mimeType,
    );
  }

  @override
  Future<Result<void, JoinGroupError>> joinGroup(int groupId) async {
    try {
      await _groupService.joinGroup(groupId);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(JoinGroupError.serverErrror);
    } catch (_) {
      return Result.failure(JoinGroupError.unknown);
    }
  }

  @override
  Future<Result<void, LeaveGroupError>> leaveGroup(int groupId) async {
    try {
      await _groupService.leaveGroup(groupId);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(LeaveGroupError.serverError);
    } catch (_) {
      return Result.failure(LeaveGroupError.unknown);
    }
  }

  @override
  Future<Result<GetMembersResponse, GetMembersError>> fetchGroupMembers(
    int groupId,
    MembersFilters filters,
  ) async {
    try {
      final membersResponse = await _groupService.fetchGroupMembers(
        groupId,
        filters,
      );
      return Result.success(membersResponse);
    } on RequestException catch (err) {
      if (err.statusCode == 403) {
        return Result.failure(GetMembersError.forbidden);
      }
      return Result.failure(GetMembersError.serverError);
    } catch (_) {
      return Result.failure(GetMembersError.unknown);
    }
  }

  @override
  Future<Result<void, RemoveMemberError>> removeGroupMember(
    int groupId,
    int memberId,
  ) async {
    try {
      await _groupService.removeGroupMember(groupId, memberId);
      return Result.success(null);
    } on RequestException catch (err) {
      if (err.statusCode == 403) {
        return Result.failure(RemoveMemberError.forbidden);
      }
      return Result.failure(RemoveMemberError.serverError);
    } catch (_) {
      return Result.failure(RemoveMemberError.unknown);
    }
  }
}
