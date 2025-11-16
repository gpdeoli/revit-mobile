class RequestException<E> implements Exception {
  const RequestException({required this.statusCode, required this.error});

  final int statusCode;
  final E? error;
}
