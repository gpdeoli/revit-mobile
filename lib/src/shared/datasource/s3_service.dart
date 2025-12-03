import 'dart:io';

import 'package:dio/dio.dart';

class S3Service {
  final Dio _dio;

  const S3Service(this._dio);

  Future<bool> uploadPresignedUrl({
    required String url,
    required File file,
    required String mimeType,
  }) async {
    try {
      final bytes = await file.readAsBytes();

      final response = await _dio.put(
        url,
        data: bytes,
        options: Options(
          headers: {'Content-Type': mimeType, 'Content-Length': bytes.length},
        ),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
