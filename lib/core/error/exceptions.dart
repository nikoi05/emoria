class ServerException implements Exception {
  final String message;
  const ServerException(
    this.message,
  );
}
class DeckException implements Exception {
  final String message;
  const DeckException(
    this.message,
  );
}


