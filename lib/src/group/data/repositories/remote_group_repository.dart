import 'dart:io';

import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/group/data/datasources/group_service.dart';
import 'package:revit_mobile/src/group/domain/errors/create_group_error.dart';
import 'package:revit_mobile/src/group/domain/errors/get_groups_error.dart';
import 'package:revit_mobile/src/group/domain/get_groups_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/domain/repositories/group_repository.dart';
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
      Future<bool> mainPhotoOperation = uploadMainPhotoImage(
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

  Future<bool> uploadMainPhotoImage({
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
}
