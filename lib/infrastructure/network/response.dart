import 'package:freezed_annotation/freezed_annotation.dart';

part 'response.freezed.dart';

@freezed
class Response<T> with _$Response<T> {
  const factory Response({
    required T data,
    required int statusCode,
    required Map<String, String> headers,
  }) = _Response;

  @override
  T get data => this.data;

  @override
  Map<String, String> get headers => this.headers;

  @override
  int get statusCode => this.statusCode;
}
