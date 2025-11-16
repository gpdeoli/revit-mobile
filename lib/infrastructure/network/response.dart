class Response<T> {
  final T data;
  final int statusCode;
  final Map<String, String> headers;

  const Response({
    required this.data,
    required this.statusCode,
    Map<String, String>? headers,
  }) : headers = headers ?? const {};
}
