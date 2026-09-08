class  ApiError {
  final String message;
  final int statusCode;
  const ApiError({required this.message, required this.statusCode});
  @override
  String toString() {
    return 'ApiError: {Message: $message, StatusCode: $statusCode}';
  }
}
