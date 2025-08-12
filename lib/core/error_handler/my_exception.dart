class MyException implements Exception {
  final String errorMessage;
  final int? statusCode;

  const MyException({
    this.errorMessage = 'An unexpected error has occurred.',
    this.statusCode,
  });
}
