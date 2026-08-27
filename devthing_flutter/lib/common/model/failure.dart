class Failure {
  final String message;
  final int? statusCode;
  final StackTrace? stackTrace;
  const Failure({required this.message, this.stackTrace, this.statusCode});
}